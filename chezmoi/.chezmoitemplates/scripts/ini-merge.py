# Merges the sections of set into the INI file on stdin, indents keys with indent, and sorts the sections when sort holds [].

import configparser
import json
import os
import sys

def sort_key(item):
    # the sentinel sorts a string after any longer string it prefixes
    return str(item).lower() + "￿"

def main():
    params = json.loads(r'''{{ toJson . }}''')

    config = configparser.ConfigParser(interpolation=None)
    config.optionxform = str
    try:
        config.read_string(sys.stdin.read())
    except configparser.Error as err:
        sys.exit(f"{os.environ.get('CHEZMOI_SOURCE_FILE', 'stdin')}: existing file is not valid INI: {err}")

    config.read_dict(params.get("set", {}))

    # an empty path sorts the sections
    sections = config.sections()
    if [] in params.get("sort", []):
        sections.sort(key=sort_key)

    for section in sections:
        sys.stdout.write(f"[{section}]\n" + "".join(f"{params['indent']}{key} = {value}\n" for key, value in config[section].items()))

if __name__ == "__main__":
    main()
