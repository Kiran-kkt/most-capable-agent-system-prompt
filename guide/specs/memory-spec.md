# Memory System — Deterministic Spec (Layer F)

> **Source:** `README.md` §SYSTEM LAYERS TO BUILD › LAYER E (Memory system); §KNOWLEDGE ACQUISITION AND WORLD MODEL; design bet #8.
> **Machine-readable rails:** [[memory-schema.yaml]]
> **See also:** [[../03-architecture-layers.md]] · [[../08-domains.md]] · [[../04-filesystem-os.md]] · [[../diagrams/layer-f-foundation.svg]]

---

## Why this is on rails

Memory is a **product surface** (design bet #8): inspectable, editable, searchable, versioned. The two decisions that *must* be repeatable rather than improvised are:

1. **Tier placement** — given a new fact, which memory type does it become?
2. **Promotion** — when does an episodic observation become durable semantic/procedural knowledge?

If those are left to model judgment they drift; the same fact lands in different places on different runs, and retrieval becomes unreliable. So both are encoded as **decision tables** in [[memory-schema.yaml]].

## The eight memory types

| Type | Holds | Lifetime |
|---|---|---|
| **hot** | current contract, plan, tasks, blockers | current run / session |
| **warm** | active project knowledge, architecture decisions, current conventions | project-active |
| **cold** | archived sessions, incident logs, old plans, historical outcomes | archival |
| **episodic** | what happened in specific runs (events, trajectories) | until consolidated |
| **semantic** | distilled facts, decisions, rules, stable concepts | durable |
| **procedural** | reusable workflows, skills, playbooks, checklists | durable |
| **preference** | user, team, environment preferences | durable, user-scoped |
| **temporal** | facts with superseded history + freshness metadata | durable, versioned |

## Required record fields (every memory record)

`id` · `type` · `scope` (global/user/project/task) · `content` · `provenance` (where it came from) · `confidence` (0–1) · `freshness` (timestamp + decay policy) · `supersedes` (id list, for temporal) · `links` (related ids) · `created_at` · `updated_at`. Full schema → [[memory-schema.yaml]].

## Tier-placement decision table (summary)

The deterministic mapping from a captured item to a memory type (full table in YAML):

| If the item is… | → type |
|---|---|
| current-run plan/contract/task/blocker | hot |
| a stable fact, rule, or decision with provenance | semantic |
| a reusable procedure/checklist/workflow | procedural |
| a user/team/environment preference | preference |
| a fact that changes over time (status, price, owner) | temporal |
| a record of a specific run's events | episodic |
| active project knowledge not yet archived | warm |
| archived/superseded project state | cold |
| *(default)* unclassified observation | episodic (pending consolidation) |

## Promotion decision table (episodic → durable)

Promotion is **triggered, not vibed**. Default deterministic triggers (tunable in YAML):

| Trigger | Action |
|---|---|
| same observation appears in **≥ 3** episodic records | promote to **semantic** (confidence = max of sources) |
| a successful trajectory repeats **≥ 2** times | distill to **procedural** (skill/playbook candidate) |
| a fact contradicts an existing semantic record | create **temporal** record; set `supersedes`; keep history |
| confidence `< 0.3` after freshness decay | demote / flag for revalidation |
| project marked archived | move warm → cold |

## Retrieval contract

- Retrieval is **scoped first** (task → project → user → global), then ranked by `confidence × freshness`.
- Always return `provenance` with retrieved facts so callers can reconcile against sources (→ [[../02-reliability-math.md]] #24).
- Support: searchable knowledge index · related-knowledge links · provenance on learned facts · confidence/freshness scores · promotion from episodic to semantic.
- **Files are the foundation.** Any index/graph mirrors the file-pack memory; it does not replace it (→ [[../04-filesystem-os.md]]).

## External-knowledge memory

The external-intelligence loop uses a `temporal`/`external` memory record shape (source, url, date, category, claim, relevance, confidence, suggested_experiment, status, outcome). See [[../09-evals-and-learning.md]] and the `external_knowledge` record in [[memory-schema.yaml]].
