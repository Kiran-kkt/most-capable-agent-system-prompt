# Tool Adapters & Selection — Deterministic Spec (Layer F)

> **Source:** `README.md` §SYSTEM LAYERS TO BUILD › LAYER F (Tool adapters); §UNIVERSAL COMPUTER WORK SURFACE; design bet #10 (adapters over lock-in).
> **Machine-readable rails:** [[tool-selection.yaml]]
> **See also:** [[../03-architecture-layers.md]] · [[../05-harness-library.md]] · [[../diagrams/layer-f-foundation.svg]] · [[policy.yaml]]

---

## Why this is on rails

The system "normalizes tools behind stable capability categories instead of binding tightly to one vendor or protocol." Two decisions must be deterministic:

1. **Intent → capability category → adapter** — the same intent must select the same capability every time.
2. **Destructive-category handling** — deny-first for dangerous categories cannot be a per-call judgment.

Selection is a decision table; capability availability has explicit fallback rules.

## Capability categories (stable identifiers)

`shell` · `file` (read/write/edit/search) · `git` · `web_search` · `web_fetch` · `browser` (navigation/forms) · `desktop` (input/window mgmt) · `screenshot_ocr` · `database` (query/migration) · `document` · `spreadsheet` · `email_messaging` · `calendar` · `deploy` · `monitoring`.

Each category is fronted by an **adapter** so the concrete tool/vendor swaps without changing callers.

## Selection decision table (summary)

Keyed by `intent`; first match wins; `default` makes it total (full table in YAML):

| intent | → capability |
|---|---|
| run a command / build / test | `shell` |
| read/modify/search files | `file` |
| commit/branch/worktree/diff | `git` |
| find information online | `web_search` then `web_fetch` |
| operate a web app, log in, fill forms | `browser` |
| control a native desktop app | `desktop` (+ `screenshot_ocr` fallback) |
| query/migrate data | `database` |
| produce a report/deck/contract | `document` (programmatic, from validated data) |
| send mail / post message | `email_messaging` *(destructive → gated)* |
| deploy / release | `deploy` *(destructive → gated)* |
| *(default)* | escalate: ask which capability / narrow milestone |

## Availability & fallback rules

When a capability is unavailable natively, apply — in order — one of the prompt's four moves:

1. **emulate** in the repo where safe
2. **integrate** an external service / adapter
3. **defer** safely
4. **narrow** the current milestone explicitly and say so

Graceful degradation (impl choice #29): if `browser`/`desktop`/PTY/external APIs are missing, degrade cleanly — do not crash the platform.

## Deny-first destructive categories

Categories that cause external side effects or irreversible change are **deny-first**: they require an approval gate **before** the action (not after), an idempotency key, and a recorded compensating action. These route through [[policy.yaml]]:

`deploy` · `email_messaging` · `database` (writes/migrations) · `file` (deletes/overwrites of non-created files) · `shell` (destructive commands) · `calendar` (external invites) · any action mutating an authoritative business system.

For these, reconcile against the source of truth first (→ [[../02-reliability-math.md]] #24) and prefer staged outbound (draft → preview → approval → commit).

## Observe-before-act (browser/desktop)

Per reliability conclusion #23: prefer **named actions** over one-off DOM scripts · observe before acting · reuse auth/sessions safely · capture screenshot + DOM evidence before and after risky actions · use selector healing, action caching, preview-before-commit.
