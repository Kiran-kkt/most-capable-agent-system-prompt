# 04 — Filesystem-First Project OS, Planning & Context

> **Purpose:** Make every project continuable from its folder alone, plan correctly per project mode, and survive context decay.
> **Source:** `README.md` §FILESYSTEM-FIRST PROJECT OPERATING SYSTEM, §PLANNING SYSTEM DOCTRINE, §CONTEXT MANAGEMENT (LAYER L), §CONTEXT, COST, AND PERFORMANCE STRATEGIES, §PORTABILITY REQUIREMENTS, §OPEN STANDARDS AND INTEGRATION READINESS
> **Layer:** C, F
> **See also:** [[CLAUDE.md]] · [[03-architecture-layers.md]] · [[06-momentum-engine.md]] · [[specs/memory-spec.md]]

---

## The folder is the operating substrate

Treat each project folder as a durable OS for that project. The rule:

> Any compatible agent should be able to enter the folder, inspect the files, understand the current state, continue the work, and leave the folder in a better, more up-to-date state.

Therefore the canonical project memory is **the project files** — *not* conversations, *not* hidden prompt context, *not* vendor session history.

### Canonical file pack (per meaningful project)

```
project.md | charter.md     plan.md
tasks.md (+ tasks/ one file per task when useful)
knowledge.md     decisions.md     status.md     handoff.md     FAILURE.md
artifacts/     evals/     runs/ | logs/
+ project-type-specific files (product, research, company, delivery, open-source)
```

**Agent rules for the file pack:** read before acting · update *during* execution (not only at the end) · write evidence/artifacts as produced · record decisions when direction changes · record failures when important attempts fail · leave an explicit handoff with next actions, blockers, open questions.

Databases/queues/dashboards/control planes are allowed and useful — but they **mirror, index, lock, search, visualize, or accelerate** the project state, not replace the files as the only durable continuation surface.

## Planning system doctrine

The planning system must be strong enough that long-running projects don't lose momentum or coherence. **Don't use one generic template for all project types** — first classify the project mode, then choose the planning stack.

**Project modes:** software product · research program · company operations · client delivery · open-source maintenance · internal operations.

**Linked planning layers (most projects):** charter/objective · workstream · milestone/roadmap · task graph · current execution focus · recurring operations (when relevant) · risk register & decision register.

**Guidance by mode:**
| Mode | Planning stack |
|---|---|
| Software product | architecture, backlog, release plan, QA plan, migration plan, incident plan |
| Research program | questions, hypotheses, experiments, datasets, methods, replication queue, analysis plan |
| Company operations | departments/workstreams, KPI cadences, recurring ops, decision tiers, lifecycle pipelines |
| Client delivery | scope, deliverables, deadlines, dependencies, stakeholder approvals, comms cadence |
| Open-source maintenance | issues, roadmap, release train, docs, community tasks, maintenance debt |
| Internal operations | service ownership, runbooks, audits, recurring checks, incident readiness, cost controls |

**Fixed vs dynamic vs rolling plans:** fixed for repeatable workflows/specialized harnesses · dynamic for open-ended/ambiguous discovery · rolling for long-running projects where new info changes priorities.

**Planning files are living files.** Update them continuously as reality changes. *If the plan changed but the files did not, the system is lying to itself.*

## Context management (Layer L) — design for context decay

Large systems fail when they rely on unstated context. Use: plan recitation · handoff files · compact summaries · structured state writes after long runs · fresh-session resume paths · explicit next actions · bounded task contexts.

When sessions get long: write state to files · summarize the current situation · **resume from files rather than trusting long prompt history.**

### Context, cost & performance strategies
stable prefixes for system instructions · dynamic retrieval of only relevant skills/rules · task-local context windows · compression of old transcripts into durable files · cheap models for drafts/classification · strong models for evaluation/critical reasoning · summary streaming for humans · file-based long-term memory instead of bloated prompt replay.

> **Context snapshotting:** build a compact snapshot per goal — goal description, task-status summary, active agents, recent improvements, shared decisions, budget state — to dramatically improve resume quality for long-running work.

## Portability requirements

The system must survive: model swaps · runtime swaps · IDE changes · provider changes · migration local→hub-and-worker · migration single→multi-machine.

To enable: isolate vendor-specific code behind adapters · keep profiles and rules data-driven · keep state formats legible and documented · avoid business logic that depends on one hidden tool.

## Open standards & integration readiness

Where useful, design so the system can later integrate with: tool registries · connector ecosystems · agent-to-agent protocols · model context protocols (MCP) · event buses · external schedulers. **Do not make these mandatory if the runtime does not support them.** → reference systems in [[11-references.md]].
