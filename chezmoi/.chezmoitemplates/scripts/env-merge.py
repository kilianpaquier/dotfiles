# Sets each key of set in the dotenv file on stdin in place, appends the missing ones sorted, and keeps every other line.

import json
import sys

def main():
    params = json.loads(r'''{{ toJson . }}''')
    wanted = params.get("set", {})
    lines = sys.stdin.read().splitlines()

    seen = set()
    for index, line in enumerate(lines):
        key, sep, _ = line.partition("=")
        if sep and key in wanted:
            lines[index] = f"{key}={wanted[key]}"
            seen.add(key)

    lines += [f"{key}={wanted[key]}" for key in sorted(wanted.keys() - seen)]
    sys.stdout.write("".join(f"{line}\n" for line in lines))

if __name__ == "__main__":
    main()
