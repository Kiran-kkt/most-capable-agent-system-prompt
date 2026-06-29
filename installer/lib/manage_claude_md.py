#!/usr/bin/env python3
"""Insert / refresh / remove the agent-os managed block in a target CLAUDE.md.

The block lives between the markers below, so re-running install replaces it in
place and uninstall removes exactly it — the rest of CLAUDE.md is untouched.

Usage:
  manage_claude_md.py install   <CLAUDE.md> <block-file>
  manage_claude_md.py uninstall <CLAUDE.md>
"""
import os
import re
import sys

START = "<!-- agent-os:start"
BLOCK_RE = re.compile(r"\n*<!-- agent-os:start.*?<!-- agent-os:end -->\n*", re.S)


def read(path):
    if not os.path.exists(path):
        return ""
    with open(path) as f:
        return f.read()


def main():
    mode = sys.argv[1]
    path = sys.argv[2]
    text = read(path)
    text = BLOCK_RE.sub("\n", text)  # remove any existing block first

    if mode == "install":
        with open(sys.argv[3]) as f:
            block = f.read().strip("\n")
        head = (text.rstrip("\n") + "\n\n") if text.strip() else ""
        text = head + block + "\n"
    elif mode == "uninstall":
        text = text.lstrip("\n")
    else:
        print(f"unknown mode: {mode}", file=sys.stderr)
        return 2

    if text.strip():
        with open(path, "w") as f:
            f.write(text)
    elif os.path.exists(path):
        # we created/emptied it and nothing else remains
        os.remove(path)
    return 0


if __name__ == "__main__":
    sys.exit(main())
