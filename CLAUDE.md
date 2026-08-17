# CLAUDE.md — Project Hub & Index

This repository holds **one artifact**: a long, runtime-agnostic system prompt that instructs a capable coding agent to build a *maximally capable, self-improving agentic operating system for computer-based work*.

- `README.md` — the **canonical, pasteable prompt** (unchanged; paste this into your agent to start building).
- `most_capable_agent_system_architecture.svg` — the **interactive overview** diagram (8 layers, click to explore).
- `guide/` — a **navigable, cross-linked companion** that re-expresses the prompt as thematic modules **without losing its essence**.
- `guide/specs/` — the **determinism layer**: the prompt's safety/reliability-critical guidance turned into machine-readable schemas + decision tables.
- `guide/diagrams/` — **one zoomed-in interactive SVG per architecture layer**.

> The `README.md` remains authoritative. The guide is a faithful restructuring for navigation and enforcement; where a spec's decision table and prose appear to differ, the **spec table is authoritative for behavior** and its `.md` records the reason.

> Relationship to the global `~/CLAUDE.md`: that file carries machine-wide guidance (e.g. the code-review-graph MCP). This project-level file complements it and does not replace it.

---

## Read order (mirrors the prompt's READER CONTRACT)

1. [guide/00-overview.md](guide/00-overview.md) — north star, "most capable", success metrics
2. [guide/01-design-bets.md](guide/01-design-bets.md) — non-negotiable design bets, core principles, rules
3. [guide/02-reliability-math.md](guide/02-reliability-math.md) — the march of nines + 27 harness conclusions
4. [guide/10-implementation-choices.md](guide/10-implementation-choices.md) — defaults, build order, first milestone, initial actions
5. [guide/03-architecture-layers.md](guide/03-architecture-layers.md) — the 8-layer spine (entry to all diagrams + specs)

Then read by need: [04 filesystem-os](guide/04-filesystem-os.md) · [05 harness library](guide/05-harness-library.md) · [06 momentum](guide/06-momentum-engine.md) · [07 interface](guide/07-interface-doctrine.md) · [08 domains](guide/08-domains.md) · [09 evals & learning](guide/09-evals-and-learning.md) · [11 references](guide/11-references.md).

---

## The 8-layer spine (guide ↔ diagram ↔ spec)

| Layer | Guide | Detail diagram | Deterministic spec |
|---|---|---|---|
| **A** Universal interface | [07-interface-doctrine.md](guide/07-interface-doctrine.md) | [layer-a-interface.svg](guide/diagrams/layer-a-interface.svg) | — |
| **B** Control plane (hub) | [03-architecture-layers.md](guide/03-architecture-layers.md) · [10](guide/10-implementation-choices.md) | [layer-b-control-plane.svg](guide/diagrams/layer-b-control-plane.svg) | [policy.yaml](guide/specs/policy.yaml) |
| **C** Task & workflow engine | [03-architecture-layers.md](guide/03-architecture-layers.md) | [layer-c-task-engine.svg](guide/diagrams/layer-c-task-engine.svg) | [task-schema.yaml](guide/specs/task-schema.yaml) · [verification-spec.md](guide/specs/verification-spec.md) |
| **D** Execution fabric & harnesses | [05-harness-library.md](guide/05-harness-library.md) | [layer-d-execution.svg](guide/diagrams/layer-d-execution.svg) | — |
| **E** Profile & skill system | [03-architecture-layers.md](guide/03-architecture-layers.md) | [layer-e-profiles.svg](guide/diagrams/layer-e-profiles.svg) | [model-routing.yaml](guide/specs/model-routing.yaml) |
| **F** Foundation services | [03-architecture-layers.md](guide/03-architecture-layers.md) · [04](guide/04-filesystem-os.md) | [layer-f-foundation.svg](guide/diagrams/layer-f-foundation.svg) | [memory-schema.yaml](guide/specs/memory-schema.yaml) · [tool-selection.yaml](guide/specs/tool-selection.yaml) · [model-routing.yaml](guide/specs/model-routing.yaml) |
| **G** Governance, policy & trust | [03-architecture-layers.md](guide/03-architecture-layers.md) | [layer-g-governance.svg](guide/diagrams/layer-g-governance.svg) | [policy.yaml](guide/specs/policy.yaml) |
| **H** Learning & self-improvement | [09-evals-and-learning.md](guide/09-evals-and-learning.md) | [layer-h-learning.svg](guide/diagrams/layer-h-learning.svg) | [verification-spec.md](guide/specs/verification-spec.md) |

> The prompt's own `LAYER A–L` scheme maps onto this spine in the reconciliation table in [03-architecture-layers.md](guide/03-architecture-layers.md).

---

## Determinism layer — what's on rails

The prompt insists: *"If something must happen every time, codify it… put it on deterministic rails."* These specs do exactly that — see [guide/specs/README.md](guide/specs/README.md).

| Subsystem | Spec (why) | Rails (what) | Layer |
|---|---|---|---|
| Memory | [memory-spec.md](guide/specs/memory-spec.md) | [memory-schema.yaml](guide/specs/memory-schema.yaml) — tier-placement + promotion decision tables | F |
| Model routing | [model-routing-spec.md](guide/specs/model-routing-spec.md) | [model-routing.yaml](guide/specs/model-routing.yaml) — `(task,profile,risk,budget)→tier`, budget gates, retries | F |
| Tool selection | [tool-selection-spec.md](guide/specs/tool-selection-spec.md) | [tool-selection.yaml](guide/specs/tool-selection.yaml) — intent→capability→adapter, deny-first | F |
| Approvals & trust | [approval-trust-spec.md](guide/specs/approval-trust-spec.md) | [policy.yaml](guide/specs/policy.yaml) — risk tiers, trust promotion, shadow ramp, side-effects | G |
| Task & verification | [verification-spec.md](guide/specs/verification-spec.md) | [task-schema.yaml](guide/specs/task-schema.yaml) — task record + completion gate | C |

Default model tier mapping (adapter-mediated, swappable): `cheap`=Haiku 4.5 · `mid`=Sonnet 4.6 · `strong`/`adversarial`=Opus 4.8.

---

## Section → guide coverage map

Every all-caps section of `README.md` lives in exactly one module's `Source:` header. Summary:

| Guide module | Covers README sections |
|---|---|
| 00-overview | intro · READER CONTRACT · NORTH STAR · WHAT "MOST CAPABLE" MEANS · SUCCESS METRICS · RUNTIME AGNOSTIC |
| 01-design-bets | NON-NEGOTIABLE DESIGN BETS · CORE PRINCIPLES · PROVEN HIGH-LEVERAGE PATTERNS · ANTI-PATTERNS · OUTPUT STYLE · STOPPING RULES · NON-NEGOTIABLE RULES |
| 02-reliability-math | RELIABILITY MATH AND HARNESS ENGINEERING · VERIFICATION STANDARDS · RELIABILITY AND SAFETY · SHADOW MODE |
| 03-architecture-layers | SYSTEM LAYERS TO BUILD · CANONICAL REPO SHAPE · MULTI-AGENT COORDINATION PATTERNS · AUTONOMY LEVELS |
| 04-filesystem-os | FILESYSTEM-FIRST PROJECT OS · PLANNING SYSTEM DOCTRINE · CONTEXT MGMT (Layer L) · CONTEXT/COST STRATEGIES · PORTABILITY · OPEN STANDARDS |
| 05-harness-library | SPECIALIZED HARNESS LIBRARY · CAPABILITY ACQUISITION LADDER · UNIVERSAL COMPUTER WORK SURFACE |
| 06-momentum-engine | MOMENTUM ENGINE + PRINCIPLE + QUEUES + SELECTION RULE + RATCHETS + ANTI-STALL + NEVER FINISH EMPTY-HANDED + COMPOUNDING LOOPS + FIRST 72 HOURS + METRICS |
| 07-interface-doctrine | HUMAN INTERFACE REQUIREMENTS · END-USER INTERFACE DOCTRINE · FRACTAL MODEL · ASK BAR · OUTPUT/MODES/INTENTS · CORE VIEWS · ALTITUDE · DISCLOSURE · EVENTS · EXPLAINABILITY · APPROVAL UX · SMALL/LONG/COMPANY/MULTI-ORG · PORTFOLIO MEMORY · TRUST & CALM · DEFAULT SHAPE · SUCCESS CRITERIA |
| 08-domains | COMPLEX PROJECT OS · COMPANY OS · SCIENCE OS · KNOWLEDGE ACQUISITION & WORLD MODEL |
| 09-evals-and-learning | EVAL PROGRAM DESIGN · GAP CLASSIFICATION · ACTIVE LEARNING · EXTERNAL INTELLIGENCE · NEWS-TO-IMPROVEMENT · EXTERNAL KNOWLEDGE MEMORY · SELF-IMPROVEMENT TARGETS · ADVANCED EXPANSION |
| 10-implementation-choices | IMPLEMENTATION POSTURE · RECOMMENDED DEFAULT IMPLEMENTATION CHOICES · RUNTIME-FIRST OPERATING PROCEDURE · ADAPTATION RULES · FOUNDATIONAL ARTIFACTS · BUILD ORDER · FIRST MILESTONE · INITIAL ACTIONS |
| 11-references | RESEARCH-INFORMED SYSTEMS · all REFERENCE sub-sections · CROSS-CUTTING META-LESSONS · Research Appendix · Subsystem Reference Map |

---

## Repository map

```
README.md                                   # canonical pasteable prompt (authoritative)
most_capable_agent_system_architecture.svg  # interactive overview (8 layers)
CLAUDE.md                                    # this hub
guide/
  00-overview.md … 11-references.md          # 12 thematic modules
  specs/                                     # determinism layer (spec.md + .yaml pairs)
    README.md  memory-spec.md memory-schema.yaml
    model-routing-spec.md model-routing.yaml
    tool-selection-spec.md tool-selection.yaml
    approval-trust-spec.md policy.yaml
    verification-spec.md task-schema.yaml
  diagrams/
    layer-a-interface.svg … layer-h-learning.svg   # 8 per-layer interactive diagrams
```

<!-- code-review-graph MCP tools -->
## MCP Tools: code-review-graph

**IMPORTANT: This project has a knowledge graph. ALWAYS use the
code-review-graph MCP tools BEFORE using Grep/Glob/Read to explore
the codebase.** The graph is faster, cheaper (fewer tokens), and gives
you structural context (callers, dependents, test coverage) that file
scanning cannot.

### When to use graph tools FIRST

- **Exploring code**: `semantic_search_nodes` or `query_graph` instead of Grep
- **Understanding impact**: `get_impact_radius` instead of manually tracing imports
- **Code review**: `detect_changes` + `get_review_context` instead of reading entire files
- **Finding relationships**: `query_graph` with callers_of/callees_of/imports_of/tests_for
- **Architecture questions**: `get_architecture_overview` + `list_communities`

Fall back to Grep/Glob/Read **only** when the graph doesn't cover what you need.

### Key Tools

| Tool | Use when |
| ------ | ---------- |
| `detect_changes` | Reviewing code changes — gives risk-scored analysis |
| `get_review_context` | Need source snippets for review — token-efficient |
| `get_impact_radius` | Understanding blast radius of a change |
| `get_affected_flows` | Finding which execution paths are impacted |
| `query_graph` | Tracing callers, callees, imports, tests, dependencies |
| `semantic_search_nodes` | Finding functions/classes by name or keyword |
| `get_architecture_overview` | Understanding high-level codebase structure |
| `refactor_tool` | Planning renames, finding dead code |

### Workflow

1. The graph auto-updates on file changes (via hooks).
2. Use `detect_changes` for code review.
3. Use `get_affected_flows` to understand impact.
4. Use `query_graph` pattern="tests_for" to check coverage.
