#!/usr/bin/env python3
"""Idempotently merge (or remove) the agent-os PreToolUse hook in a target
.claude/settings.json without clobbering the user's existing settings.

Usage:
  merge_settings.py install   <settings.json> <hook-command>
  merge_settings.py uninstall <settings.json>
"""
import json
import os
import sys

MATCHER = "Bash|Write|Edit|MultiEdit"
MARKER = "enforce-policy.py"  # how we recognize our own entry


def load(path):
    if not os.path.exists(path):
        return {}
    try:
        with open(path) as f:
            return json.load(f)
    except (json.JSONDecodeError, OSError):
        return {}


def is_ours(entry):
    return any(MARKER in h.get("command", "") for h in entry.get("hooks", []))


def save(path, data):
    os.makedirs(os.path.dirname(path) or ".", exist_ok=True)
    with open(path, "w") as f:
        json.dump(data, f, indent=2)
        f.write("\n")


def main():
    mode = sys.argv[1]
    path = sys.argv[2]
    data = load(path)
    pre = data.setdefault("hooks", {}).setdefault("PreToolUse", [])
    # strip any prior agent-os entry first => re-runs never duplicate
    pre[:] = [e for e in pre if not is_ours(e)]

    if mode == "install":
        command = sys.argv[3]
        pre.append({"matcher": MATCHER, "hooks": [{"type": "command", "command": command}]})
    elif mode == "uninstall":
        if not pre:
            data["hooks"].pop("PreToolUse", None)
        if not data.get("hooks"):
            data.pop("hooks", None)
    else:
        print(f"unknown mode: {mode}", file=sys.stderr)
        return 2

    save(path, data)
    return 0


if __name__ == "__main__":
    sys.exit(main())
