# agent-os installer

Wires the deterministic rails from this repo into a target repo's **Claude Code
surfaces** so a coding agent follows them automatically — no manual copying.

```sh
cd /path/to/your-project
/path/to/most-capable-agent-system-prompt/install.sh        # install here
./install.sh --target /path/to/your-project                 # or target explicitly
./install.sh --dry-run                                      # print the plan only
./install.sh --uninstall                                    # remove cleanly
```

Requires `python3`. Idempotent — re-running refreshes the rails and never
duplicates state.

## What it installs (operative only)

| Tier | Files | Surface |
|---|---|---|
| **Always-on** | 5 YAML decision tables → `.claude/agent-os/rails/` | `@import`ed from `CLAUDE.md` (~5K tokens/session) |
| **On-demand** | `*-spec.md` rationale + operative modules → `.claude/agent-os/doctrine/` | read by the agent only when a rail is ambiguous |
| **Enforcement** | `enforce-policy.py` + `enforcement.json` → `.claude/hooks/` | a live **PreToolUse** hook registered in `settings.json` |

Excluded by design: `README.md`, diagrams, `00-overview`, `08-domains`,
`11-references` — explanation/reference, not behavior.

## Enforcement (v1, tool-agnostic)

`enforce-policy.py` classifies each tool call into a `policy.yaml` tier at
`autonomy_level=supervised`, then maps it to a Claude Code permission decision:

- **block_until_human → `deny`** — e.g. `rm -rf /`, `mkfs`, `dd of=/dev/…`
- **require_approval → `ask`** — recursive deletes, force-push, `terraform
  apply`, `DROP TABLE`, pipe-to-shell, writes to `.env`/keys/CI workflows
- everything else → untouched (exit 0)

It **fails open** (never blocks) if its config or input is unreadable — a broken
guard must not brick the agent. Tune coverage by editing
`.claude/hooks/enforcement.json`; the canonical decision table stays in
`policy.yaml`.

Validate offline anytime:

```sh
python3 .claude/hooks/enforce-policy.py --selftest
```

## Layout in this repo

```
install.sh                       # the installer (run from a target repo)
installer/
  hooks/enforce-policy.py        # PreToolUse enforcement hook (copied to target)
  hooks/enforcement.json         # rail-driven classifier (the editable knob)
  lib/merge_settings.py          # idempotent settings.json hook merge/remove
  lib/manage_claude_md.py        # idempotent CLAUDE.md managed-block insert/remove
  templates/claude-md-block.md   # the managed block written into CLAUDE.md
```
