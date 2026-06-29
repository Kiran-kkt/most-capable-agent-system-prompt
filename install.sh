#!/usr/bin/env sh
# agent-os installer — wires the deterministic rails into a target repo's
# Claude Code surfaces (CLAUDE.md @imports + on-demand doctrine + a live
# PreToolUse enforcement hook). Portable: run it from inside any repo.
#
#   ./install.sh                 # install into the current directory
#   ./install.sh --target DIR    # install into DIR
#   ./install.sh --dry-run       # print the plan, change nothing
#   ./install.sh --uninstall     # remove everything this installer added
#
# Idempotent: re-running refreshes the rails and never duplicates state.
set -eu

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
SOURCE="$SCRIPT_DIR"
TARGET="$PWD"
DRY_RUN=false
UNINSTALL=false

# --- curated include set (operative only; no README/diagrams/overview) -------
RAILS="policy.yaml model-routing.yaml tool-selection.yaml memory-schema.yaml task-schema.yaml"
SPECS="approval-trust-spec.md model-routing-spec.md tool-selection-spec.md memory-spec.md verification-spec.md README.md"
MODULES="01-design-bets.md 02-reliability-math.md 03-architecture-layers.md 06-momentum-engine.md 10-implementation-choices.md"

usage() { sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }

while [ $# -gt 0 ]; do
  case "$1" in
    --target) TARGET=$2; shift 2 ;;
    --target=*) TARGET=${1#*=}; shift ;;
    --dry-run) DRY_RUN=true; shift ;;
    --uninstall) UNINSTALL=true; shift ;;
    -h|--help) usage 0 ;;
    *) printf 'unknown argument: %s\n\n' "$1" >&2; usage 2 ;;
  esac
done

command -v python3 >/dev/null 2>&1 || { echo "error: python3 is required" >&2; exit 1; }
TARGET=$(cd "$TARGET" 2>/dev/null && pwd) || { echo "error: target not found: $TARGET" >&2; exit 1; }

AOS="$TARGET/.claude/agent-os"
RAILS_DST="$AOS/rails"
SPECS_DST="$AOS/doctrine/specs"
MOD_DST="$AOS/doctrine/modules"
HOOKS_DST="$TARGET/.claude/hooks"
SETTINGS="$TARGET/.claude/settings.json"
CLAUDE_MD="$TARGET/CLAUDE.md"
HOOK_CMD='python3 "$CLAUDE_PROJECT_DIR/.claude/hooks/enforce-policy.py"'

LBL="install"; $DRY_RUN && LBL="dry-run"; $UNINSTALL && LBL="uninstall"
printf '\n  agent-os %s\n  source: %s\n  target: %s\n\n' "$LBL" "$SOURCE" "$TARGET"

do_mkdir() { if $DRY_RUN; then printf '    mkdir -p %s\n' "$1"; else mkdir -p "$1"; fi; }
do_cp()    { if $DRY_RUN; then printf '    cp %s -> %s\n' "$(basename "$1")" "${2#$TARGET/}"; else cp "$1" "$2"; fi; }
do_chmod() { if $DRY_RUN; then printf '    chmod %s %s\n' "$1" "${2#$TARGET/}"; else chmod "$1" "$2"; fi; }
do_rm()    { if $DRY_RUN; then printf '    rm -rf %s\n' "${1#$TARGET/}"; else rm -rf "$1"; fi; }
do_py()    { if $DRY_RUN; then printf '    python3 %s\n' "$(basename "$1") $2 ${4:+...}"; else python3 "$@"; fi; }

if $UNINSTALL; then
  echo "  removing rails, doctrine, and hook:"
  do_rm "$AOS"
  do_rm "$HOOKS_DST/enforce-policy.py"
  do_rm "$HOOKS_DST/enforcement.json"
  echo "  detaching hook from settings.json and CLAUDE.md:"
  [ -f "$SETTINGS" ] && do_py "$SOURCE/installer/lib/merge_settings.py" uninstall "$SETTINGS"
  [ -f "$CLAUDE_MD" ] && do_py "$SOURCE/installer/lib/manage_claude_md.py" uninstall "$CLAUDE_MD"
  printf '\n  done.\n\n'
  exit 0
fi

# --- preflight: every source file must exist --------------------------------
missing=0
for f in $RAILS; do [ -f "$SOURCE/guide/specs/$f" ] || { echo "  missing rail: guide/specs/$f" >&2; missing=1; }; done
for f in $SPECS; do [ -f "$SOURCE/guide/specs/$f" ] || { echo "  missing spec: guide/specs/$f" >&2; missing=1; }; done
for f in $MODULES; do [ -f "$SOURCE/guide/$f" ] || { echo "  missing module: guide/$f" >&2; missing=1; }; done
[ "$missing" -eq 0 ] || { echo "  aborting: run from the agent-os repo." >&2; exit 1; }

echo "  rails -> .claude/agent-os/rails/ (always-on @imports)"
do_mkdir "$RAILS_DST"
for f in $RAILS; do do_cp "$SOURCE/guide/specs/$f" "$RAILS_DST/$f"; done

echo "  doctrine -> .claude/agent-os/doctrine/ (on-demand)"
do_mkdir "$SPECS_DST"; do_mkdir "$MOD_DST"
for f in $SPECS; do do_cp "$SOURCE/guide/specs/$f" "$SPECS_DST/$f"; done
for f in $MODULES; do do_cp "$SOURCE/guide/$f" "$MOD_DST/$f"; done

echo "  enforcement hook -> .claude/hooks/"
do_mkdir "$HOOKS_DST"
do_cp "$SOURCE/installer/hooks/enforce-policy.py" "$HOOKS_DST/enforce-policy.py"
do_cp "$SOURCE/installer/hooks/enforcement.json" "$HOOKS_DST/enforcement.json"
do_chmod +x "$HOOKS_DST/enforce-policy.py"

echo "  registering PreToolUse hook in settings.json"
do_py "$SOURCE/installer/lib/merge_settings.py" install "$SETTINGS" "$HOOK_CMD"

echo "  writing managed block into CLAUDE.md"
do_py "$SOURCE/installer/lib/manage_claude_md.py" install "$CLAUDE_MD" "$SOURCE/installer/templates/claude-md-block.md"

if ! $DRY_RUN; then
  printf 'agent-os rails v1 — installed %s from %s\n' "$(date -u +%Y-%m-%dT%H:%MZ)" "$SOURCE" > "$AOS/VERSION"
fi

printf '\n  done. always-on: 5 rails imported into CLAUDE.md. enforcement: live.\n'
printf '  verify the hook offline:  python3 %s --selftest\n\n' "${HOOKS_DST#$TARGET/}/enforce-policy.py"
