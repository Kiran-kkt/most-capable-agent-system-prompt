<!-- agent-os:start — managed by install.sh; edits between these markers are overwritten on re-install -->
## Agent OS — deterministic rails (always-on)

These machine-readable decision tables are **authoritative for behavior**. Follow them. A table's `default` row (or a field that explicitly delegates to judgment) is your only license to improvise — and read the rationale before you do.

@.claude/agent-os/rails/policy.yaml
@.claude/agent-os/rails/tool-selection.yaml
@.claude/agent-os/rails/model-routing.yaml
@.claude/agent-os/rails/memory-schema.yaml
@.claude/agent-os/rails/task-schema.yaml

**Enforcement is live.** A PreToolUse hook (`.claude/hooks/enforce-policy.py`) gates destructive Bash and file actions per `policy.yaml` — fresh installs run at `autonomy_level=supervised`, so destructive actions hit the approval gate. Don't route around it; satisfy the gate. Tune what's gated in `.claude/hooks/enforcement.json`.

**Reasoning on demand** (do *not* load unless a rail is ambiguous or you're extending it): `.claude/agent-os/doctrine/` holds the spec rationale (`specs/`) and operative doctrine (`modules/`: design bets, reliability math, momentum engine, implementation choices).
<!-- agent-os:end -->
