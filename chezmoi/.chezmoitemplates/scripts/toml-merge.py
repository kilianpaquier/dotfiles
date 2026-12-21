# Merges set into the TOML file on stdin, where tables merge, other values replace the file's and "" only fills a missing key, then applies unset and sort.

import json
import os
import sys

import tomlkit

def lookup(table, path):
    for key in path:
        if not isinstance(table, dict) or key not in table:
            return None
        table = table[key]
    return table

def sort_key(item):
    # the sentinel sorts a string after any longer string it prefixes
    return str(item).lower() + "￿"

def merge(table, wanted):
    for key, value in wanted.items():
        existing = table.get(key)
        if isinstance(value, dict) and isinstance(existing, dict):
            merge(existing, value)
        elif value != "" or key not in table:
            table[key] = value

def main():
    params = json.loads(r'''{{ toJson . }}''')

    try:
        doc = tomlkit.parse(sys.stdin.read())
    except tomlkit.exceptions.ParseError as err:
        sys.exit(f"{os.environ.get('CHEZMOI_SOURCE_FILE', 'stdin')}: existing file is not valid TOML: {err}")
    merge(doc, params.get("set", {}))

    # remove unwanted keys from TOML file
    for *parents, key in params.get("unset", []):
        table = lookup(doc, parents)
        if isinstance(table, dict):
            table.pop(key, None)

    # re-append keys in order, tomlkit has no sort, popping every key first since tomlkit picks a table's blank line against the item before it
    for path in params.get("sort", []):
        table = lookup(doc, path)
        if isinstance(table, dict):
            table.update([(key, table.pop(key)) for key in sorted(table, key=sort_key)])

    # a re-appended table keeps the blank lines it ended with, so each run of blank lines shrinks to one and the file has none at its ends
    lines = tomlkit.dumps(doc).strip("\n").splitlines()
    sys.stdout.write("".join(f"{line}\n" for line, after in zip(lines, lines[1:] + ["end"]) if line or after))

if __name__ == "__main__":
    main()
