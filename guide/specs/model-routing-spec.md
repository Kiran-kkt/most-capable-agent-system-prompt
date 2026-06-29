# Model Routing & Economics — Deterministic Spec (Layer F)

> **Source:** `README.md` §SYSTEM LAYERS TO BUILD › LAYER G (Model routing & economics); §RECOMMENDED DEFAULT IMPLEMENTATION CHOICES #13, #20, #21; design bet #10 (adapters).
> **Machine-readable rails:** [[model-routing.yaml]]
> **See also:** [[../03-architecture-layers.md]] · [[../06-momentum-engine.md]] (cost loop) · [[../diagrams/layer-e-profiles.svg]] · [[../diagrams/layer-f-foundation.svg]]

---

## Why this is on rails

The system "does not treat all tasks equally." Cost and capability only stay predictable if the **same task class routes to the same model tier every time**. Routing is therefore a decision table keyed by `(task_type, profile, risk_level, budget_state)` → tier, not a per-call judgment. Everything sits **behind an adapter** so providers/model IDs swap without touching callers.

## Tiers (stable identifiers) and the default mapping

Tiers are abstract; the concrete mapping is the only provider-specific part and lives in one place:

| Tier | Use for | Default model (swappable) |
|---|---|---|
| `cheap` | drafts, classification, tagging, summarization, narrow repeated subtasks | **Haiku 4.5** (`claude-haiku-4-5-20251001`) |
| `mid` | standard execution, coding, routine tool use | **Sonnet 4.6** (`claude-sonnet-4-6`) |
| `strong` | planning, debugging, review, hard reasoning, critical synthesis | **Opus 4.8** (`claude-opus-4-8`) |
| `adversarial` | skeptical review, red-team, judge/verifier of high-risk changes | **Opus 4.8** (separate context from the author) |

> Defaulting to the latest, most capable Claude models is intentional. Because routing is adapter-mediated, replacing these IDs (or pointing a tier at a non-Claude provider) is a one-line change in [[model-routing.yaml]] — no caller changes.

## Routing decision table (summary)

Keyed by the task's `(task_type, profile, risk_level, budget_state)`; first match wins; a `default` row makes it total. Examples (full table in YAML):

| task_type | profile | risk | budget | → tier |
|---|---|---|---|---|
| classify / tag / summarize | any | low | ok | `cheap` |
| code / execute | coder | low–med | ok | `mid` |
| plan / decompose | planner | any | ok | `strong` |
| review / verify | reviewer | high | ok | `adversarial` |
| any | any | high | ok | `strong` (min floor) |
| any | any | any | exceeded | **halt → approval** (see budget gates) |
| *(default)* | — | — | ok | `mid` |

**Risk floor rule:** `risk_level: high` never routes below `strong`, regardless of task_type — a deterministic safety floor.

## Budget gates

Budgets are tracked per task / goal / project / day (impl choice #19). Gate states feed the routing table:

| budget_state | behavior |
|---|---|
| `ok` | route normally |
| `warning` (≥ 80% of limit) | route normally, emit alert event |
| `exceeded` | **pause** task, require approval before any further spend → [[policy.yaml]] |

## Cost-aware retry policy

Aligned with impl choice #13 (retry once, then change strategy or escalate):

1. First failure → **retry once at the same tier with variation** (not the same command).
2. Second failure → **escalate one tier** (`cheap→mid→strong`) *only if* `risk` justifies and budget is `ok`; otherwise escalate to a human.
3. Never blind-retry the same call more than once. Never auto-escalate past `strong` without approval.

## Tracking (economics)

Track tokens by task · tokens by model · cost by session · cost by goal · cost by domain. These feed the **cost loop** in [[../06-momentum-engine.md]] (replace expensive steps with cheaper models, narrower subagents, cached artifacts, or deterministic code).
