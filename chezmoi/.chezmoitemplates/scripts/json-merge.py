# Merges set into the JSON or JSONC file on stdin, where lists gain missing items and override paths replace values, then applies unset, sort and inline (one-line short values).

import json
import os
import sys

from itertools import takewhile

import json5

INLINE_MAX = 60

class InlineEncoder(json5.JSON5Encoder):
    def encode(self, obj, seen, level, *, as_key):
        text = super().encode(obj, seen, level, as_key=as_key)
        line = " ".join(part.strip() for part in text.split("\n"))
        if isinstance(obj, list):
            line = f"[{line[2:-2]}]"
        return line if level and len(line) <= INLINE_MAX else text

def lookup(table, path):
    for key in path:
        if not isinstance(table, dict) or key not in table:
            return None
        table = table[key]
    return table

def sort_key(item):
    # the sentinel sorts a string after any longer string it prefixes
    return str(item).lower() + "￿"

def merge(table, wanted, overrides, path=()):
    for key, value in wanted.items():
        here = (*path, key)
        existing = table.get(key)
        if here in overrides:
            table[key] = value
        elif isinstance(value, dict) and isinstance(existing, dict):
            merge(existing, value, overrides, here)
        elif isinstance(value, list) and isinstance(existing, list):
            existing.extend(item for item in value if item not in existing)
        else:
            table[key] = value

def main():
    params = json.loads(r'''{{ toJson . }}''')

    text = sys.stdin.read()
    # keep the leading comment lines (JSONC), written back above the merged document
    head = "".join(takewhile(lambda line: line.startswith("//"), text.splitlines(keepends=True)))
    body = text[len(head):]
    try:
        doc = json5.loads(body) if body.strip() else {}
    except ValueError as err:
        sys.exit(f"{os.environ.get('CHEZMOI_SOURCE_FILE', 'stdin')}: existing file is not valid JSON: {err}")
    before = json.dumps(doc)

    # an overridden path is assigned in place, since delete+reinsert would move the key to the dict's end
    merge(doc, params.get("set", {}), {tuple(path) for path in params.get("override", [])})

    # remove unwanted keys
    for *parents, key in params.get("unset", []):
        table = lookup(doc, parents)
        if isinstance(table, dict):
            table.pop(key, None)

    # sort merged list values or dict keys in place
    for path in params.get("sort", []):
        # an empty path sorts the root keys
        target = lookup(doc, path)
        if isinstance(target, dict):
            target.update([(key, target.pop(key)) for key in sorted(target, key=sort_key)])
        elif isinstance(target, list):
            target.sort(key=sort_key)

    # an unchanged document keeps the target's bytes, which spares the tool's own escapes, spacing and comments a diff
    if body.strip() and json.dumps(doc) == before:
        sys.stdout.write(text)
        return

    sys.stdout.write(head)
    if params.get("inline"):
        json5.dump(doc, sys.stdout, cls=InlineEncoder, ensure_ascii=False, indent=params["indent"], quote_keys=True, trailing_commas=False)
    else:
        json.dump(doc, sys.stdout, indent=params["indent"], ensure_ascii=False)

    # keep the target's trailing newline as its tool wrote it (docker omits it), so a rewrite shows no diff
    if not body.strip() or body.endswith("\n"):
        sys.stdout.write("\n")

if __name__ == "__main__":
    main()
