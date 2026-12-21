# Merges the YAML text of set into the YAML file on stdin, where maps merge and a list takes the wanted items, then the file's own scalar items, then applies unset.

import json
import os
import sys

from ruamel.yaml import YAML
from ruamel.yaml.error import YAMLError

def lookup(table, path):
    for key in path:
        if not isinstance(table, dict) or key not in table:
            return None
        table = table[key]
    return table

def merge(table, wanted):
    for key, value in wanted.items():
        existing = table.get(key)
        if isinstance(value, dict) and isinstance(existing, dict):
            merge(existing, value)
            continue
        # a nested item of the file gives way to the wanted ones, since it can't be told apart from an outdated wanted item
        if isinstance(value, list) and isinstance(existing, list):
            value.extend(item for item in existing if not isinstance(item, (dict, list)) and item not in value)
        table[key] = value

def main():
    params = json.loads(r'''{{ toJson . }}''')

    yaml = YAML()
    yaml.indent(**params["indent"])
    yaml.preserve_quotes = True
    # wrapping at the default 80 columns would rewrite the tool's long values
    yaml.width = 4096

    text = sys.stdin.read()
    wanted = yaml.load(params.get("set", "")) or {}
    try:
        doc = yaml.load(text) if text.strip() else None
    except YAMLError as err:
        sys.exit(f"{os.environ.get('CHEZMOI_SOURCE_FILE', 'stdin')}: existing file is not valid YAML: {err}")

    before = json.dumps(doc, default=str)
    # a new file takes set whole, which carries the partial's comments into it
    if doc is None:
        doc = wanted
    else:
        merge(doc, wanted)

    # remove the key or list item each unset path ends on
    for *parents, last in params.get("unset", []):
        table = lookup(doc, parents)
        if isinstance(table, dict):
            table.pop(last, None)
        elif isinstance(table, list) and last in table:
            table.remove(last)

    # an unchanged document keeps the target's bytes, since ruamel.yaml normalizes indentation
    if text.strip() and json.dumps(doc, default=str) == before:
        sys.stdout.write(text)
        return

    yaml.dump(doc, sys.stdout)

if __name__ == "__main__":
    main()
