# 03 — Architecture: The 8-Layer Spine

> **Purpose:** The canonical layer model that organizes the whole guide, the diagrams, and the specs.
> **Source:** `README.md` §SYSTEM LAYERS TO BUILD, §CANONICAL REPO SHAPE, §MULTI-AGENT COORDINATION PATTERNS, §AUTONOMY LEVELS
> **Layer:** all
> **See also:** [[CLAUDE.md]] · [[../most_capable_agent_system_architecture.svg]] (overview) · per-layer diagrams in [[diagrams/]] · [[specs/]]

---

## The spine and the overview diagram

The overview diagram `most_capable_agent_system_architecture.svg` defines **8 canonical layers (A–H)**. This guide and the per-layer SVGs use those 8 layers as the organizing spine. Each layer has a dedicated, zoomed-in interactive diagram.

| Layer | Name | Key components | Detail diagram | Specs |
|---|---|---|---|---|
| **A** | Universal interface | Ask bar, Session viewer, Approval queue, Dashboards | [[diagrams/layer-a-interface.svg]] | — (see [[07-interface-doctrine.md]]) |
| **B** | Control plane (hub) | Goal intake, Machines, Sessions, Budgets, Audit logs | [[diagrams/layer-b-control-plane.svg]] | [[specs/policy.yaml]] |
| **C** | Task & workflow engine | Goal decomposer, Task graph, Dependencies, Workflow modes | [[diagrams/layer-c-task-engine.svg]] | [[specs/task-schema.yaml]], [[specs/verification-spec.md]] |
| **D** | Execution fabric & harnesses | General/Coding/Browser/Doc&ops/Science harnesses, workers | [[diagrams/layer-d-execution.svg]] | [[05-harness-library.md]] |
| **E** | Profile & skill system | Planner, Reviewer, Browser op, Researcher, +profiles | [[diagrams/layer-e-profiles.svg]] | [[specs/model-routing.yaml]] |
| **F** | Foundation services | **Memory**, **Tool adapters**, **Model router** | [[diagrams/layer-f-foundation.svg]] | [[specs/memory-schema.yaml]], [[specs/tool-selection.yaml]], [[specs/model-routing.yaml]] |
| **G** | Governance, policy & trust | Risk levels, Approvals, Trust scores, Idempotency | [[diagrams/layer-g-governance.svg]] | [[specs/policy.yaml]] |
| **H** | Learning & self-improvement | Eval engine, Gap classifier, Self-improve, Incident loop | [[diagrams/layer-h-learning.svg]] | (see [[09-evals-and-learning.md]]) |

> **The deterministic-critical subsystems live in Layers F and G.** That is where the machine-readable specs attach most heavily — see [[specs/README.md]].

## Reconciliation: prompt's LAYER A–L → spine A–H

The prompt's own `SYSTEM LAYERS TO BUILD` numbers layers differently. No content is orphaned — it maps as follows:

| Prompt layer | Title | → Spine layer |
|---|---|---|
| LAYER A | Control plane | **B** |
| LAYER B | Execution fabric | **D** |
| LAYER C | Task graph engine | **C** |
| LAYER D | Skill & profile system | **E** |
| LAYER E | Memory system | **F** |
| LAYER F | Tool adapters | **F** |
| LAYER G | Model routing & economics | **F** |
| LAYER H | Governance, policy & trust | **G** |
| LAYER I | Evaluation & learning engine | **H** |
| LAYER J | Self-improvement engine | **H** |
| LAYER K | Observability & incidents | **H** |
| LAYER L | Context management | **C/F** (doctrine in [[04-filesystem-os.md]]) |
| (Interface doctrine sections) | Human-facing surface | **A** |

## Layer responsibilities (condensed)

**A — Universal interface.** One ask surface; see/control anything authorized. Full doctrine in [[07-interface-doctrine.md]].

**B — Control plane.** Eventually supports: authentication/identity · machine registry · agent registry · session history · goal intake · task-queue visibility · approvals · audit logs · cost tracking · trust levels · project dashboards · recurring workflows · incident views · shared project memory · file access & remote execution.

**C — Task graph engine.** Goals decompose into tasks; tasks depend on tasks; fan out/in; create sub-tasks; can be blocked/retried/escalated/cancelled; carry explicit Definition of Done; store evidence, artifacts, budget, urgency, policy level. Task fields → [[specs/task-schema.yaml]].

**D — Execution fabric.** Worker processes/daemons that: poll for claimable tasks · filter by skills/permissions · operate in isolated work contexts · stream output · record tool usage · emit metrics · recover from crash/disconnection · support persistent mode · hand off state across restarts. Houses the harness library → [[05-harness-library.md]].

**E — Skill & profile system.** Don't hard-code intelligence into one giant prompt. Profiles define: task types handled · tools usable · preferred model routing · rules · verification standard · escalation rules. Typical profiles: planner, task specifier, candidate generator, tester, reviewer, security auditor, research analyst, browser operator, desktop operator, document analyst, deployer, QA evaluator, self improver, incident responder, coordinator, finance operator, science operator. **Profiles are loadable behavior packs, not sacred identities.**

**F — Foundation services.** The three deterministic-critical subsystems:
- **Memory** — layered (hot/warm/cold/episodic/semantic/procedural/preference/temporal). → [[specs/memory-spec.md]]
- **Tool adapters** — normalize tools behind stable capability categories. → [[specs/tool-selection-spec.md]]
- **Model router** — cheap models for drafts/classification, strong for planning/review/hard reasoning; per-profile routing; budget tracking; pause/approve on overrun; cost-aware retries. → [[specs/model-routing-spec.md]]

**G — Governance, policy & trust.** role-based permissions · task risk levels · per-action approval gates · trust progression by skill/domain · deny-first for destructive actions · secret redaction · auditability · incident creation for violations/near misses. → [[specs/approval-trust-spec.md]]

**H — Learning & self-improvement.** Eval program + gap classification + two-mode self-improvement + observability/incidents. → [[09-evals-and-learning.md]]

## Autonomy levels (Layer G)

| Level | Meaning |
|---|---|
| **supervised** | almost all meaningful actions need human approval |
| **guided** | low-risk actions proceed, risky ones pause |
| **autonomous** | most routine work proceeds within policy and budget |
| **trusted** | high-confidence operation in bounded domains with post-hoc audit |

**Promotion is earned from outcomes, not manually declared.** Thresholds in [[specs/approval-trust-spec.md]].

## Multi-agent coordination patterns

Support multiple patterns, not one: solo execution (simple) · planner→executor (medium) · planner/generator/evaluator (higher stakes) · generator vs adversarial reviewer (risky changes) · parallel workers (independent subtasks) · coordinator + specialists (broad goals) · proactive background agents (monitoring/improvement).

Two scales of parallelism: **one-machine** (multiple isolated workers, independent subtasks) and **multi-machine same-project** (instances on different computers collaborate via one shared task graph + file pack).

**Rules for parallelism:** never have multiple workers edit the same files blindly · coordinate through tasks/ownership/worktrees/branches · default parallel coding work to **one git worktree per owned task / machine lane** · don't share one mutable working tree unless work is serialized · merge only after verification · define per-project concurrency limits and workstream boundaries · use explicit handoffs, lock recovery, artifact references when work moves between machines · keep folder + task state synchronized enough for a different machine to continue without hidden context.

## Canonical repo shape (when scaffolding from scratch)

```
/hub or /control-plane
/workers
/agents
/skills
/rules
/evals
/memory
/docs
/scripts
/workflows
/projects/<project-id>/{project.md, plan.md, tasks.md|tasks/, knowledge.md,
                        decisions.md, status.md, handoff.md, artifacts/}
/incidents
/.agent or /.system   # live state when appropriate
```

Use any structure that fits the codebase; this is the default if starting from zero. Project file-pack rules → [[04-filesystem-os.md]].
