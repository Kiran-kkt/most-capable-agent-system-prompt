# 01 — Design Bets, Core Principles & Rules

> **Purpose:** The strong, non-negotiable opinions that shape every other decision.
> **Source:** `README.md` §NON-NEGOTIABLE DESIGN BETS, §CORE PRINCIPLES, §IMPLEMENTATION PATTERNS THAT HAVE PROVEN HIGH LEVERAGE, §ANTI-PATTERNS TO AVOID, §OUTPUT STYLE, §STOPPING RULES, §NON-NEGOTIABLE RULES
> **Layer:** all (cross-cutting)
> **See also:** [[CLAUDE.md]] · [[00-overview.md]] · [[02-reliability-math.md]] · [[03-architecture-layers.md]] · [[10-implementation-choices.md]]

---

## The default architecture (if forced to choose)

- one strong **generalist execution agent**
- one explicit **task graph and workflow layer**
- one **verifier / reviewer layer**
- one durable **memory and artifact layer**
- one **control plane** for humans

**Do not default to a swarm of agents talking to each other.** Begin with a strong single-agent baseline plus explicit workflows; add multi-agent patterns only where they clearly outperform simpler control flow. The end state still supports controlled parallelism on one machine and coordinated same-project work across machines — *after* the simpler baseline is reliable.

## Non-negotiable design bets

1. **Start with a powerful single-agent baseline.** Add more agents only when: work is embarrassingly parallel · a reviewer must be separate from the author · the task is long-running and benefits from background specialists · different machines/tool environments are required. The user can experience one universal surface while the system internally routes work.
2. **Separate open-ended reasoning from deterministic workflows.** Workflows for routing, retries, approvals, timers, checkpoints, fan-out/in. Open-ended agents for ambiguous reasoning, research, creative problem solving.
3. **Build a task graph, not a chat transcript with side effects.** Real state = goals, tasks, events, artifacts, metrics, approvals, incidents, knowledge. Chat is one surface over that state.
4. **Make per-project state file-first.** Markdown/repo-visible files are canonical for plan, tasks, knowledge, decisions, handoffs, artifacts. Databases hold queueing, events, sessions, metrics, costs, approvals, indexing. → [[04-filesystem-os.md]]
5. **Make verification a separate concern.** The same unverified step must not both produce and certify a result. Prefer planner/executor → verifier → reviewer/approval. → [[02-reliability-math.md]]
6. **Make research mode and action mode distinct.** Research optimizes breadth, citations, uncertainty, progress visibility. Action optimizes execution safety, approvals, state changes, rollback.
7. **Treat browser and desktop automation as real infrastructure** — own reliability, session persistence, replayability, verification.
8. **Treat memory as a product surface** — inspectable, editable, searchable, versioned. Hidden memory is a liability. → [[specs/memory-spec.md]]
9. **Favor typed interfaces and explicit schemas.** Tasks, tool calls, artifacts, decisions, eval results all have structure. → [[specs/task-schema.yaml]]
10. **Prefer adapters over lock-in.** Wrap model providers, tools, browser backends, storage, runtimes behind adapters.
11. **Local-first default, cloud-scale expansion path.** Repo-local state first; design so workers/schedulers/dashboards/heavy tasks can move remote later.
12. **Most gains come from better loops, not bigger prompts.** Stronger task specs, better tools, cleaner verification, improved memory, clearer dashboards, tighter evals, better routing.
13. **Every repeated success → reusable asset** (skill, playbook, macro, workflow, template).
14. **Every repeated failure → test or guardrail.** Fail twice similarly → make recurrence much harder without detection.
15. **Optimize the full loop before breadth.** A wide but broken system is worse than a narrow closed-loop one.

## Core principles

1. **Task-based, not role-based.** Decompose goals into explicit tasks with skill tags + dependencies. Avoid "the researcher agent" / "the CEO agent" mythology unless those are loadable skill profiles.
2. **Pull-based execution.** Workers poll a queue, claim eligible work, execute, verify, report.
3. **Dynamic skill loading.** Behavior assembled from profiles, prompts, tools, policies, retrieval — all evolvable.
4. **Transparent state.** Important state in inspectable files or durable stores, not only model context.
5. **Verification-first completion.** Nothing is done until the checks that prove it run.
6. **One-change self-improvement.** Prefer one change, one eval slice, one decision. Avoid giant prompt churn.
7. **Safety by design.** Separate low-risk autonomy from high-risk actions; checkpoints, rollbacks, audit logs, approvals, budgets, trust progression.
8. **Runtime agnosticism.** Adapt to the runtime found, don't assume a vendor.
9. **File-based collaboration.** Parallel agents coordinate through durable files, task records, logs.
10. **Filesystem-first project state.** Every project continuable from its folder alone. Chat optional; files required.
11. **Capability expansion loop.** Every failure is a clue about missing skill, tool, memory, eval, policy, or architecture.
12. **Human legibility.** Dashboards, plans, evidence, controls. A powerful invisible system is unacceptable.
13. **Migration resilience.** Assume runtime/model/tools/provider may change. Preserve portability.

## Proven high-leverage patterns

- Visible session per task > hidden background execution.
- Skeptical evaluator > self-certification.
- Task graph > inbox of vague agent messages.
- Tiny number of profiles > dozens of overlapping "roles".
- Markdown plan + structured queue > either alone.
- One-change eval loop > bulk prompt rewrites.
- Simple machine scoring heuristic > premature scheduling complexity.
- Per-skill trust > one global autonomy switch.
- Explicit approval rules > hoping the agent "knows" what is risky.
- Proactive goals from project-state scans > passive waiting.
- Resumable files and snapshots > trusting long model context.
- Retry with variation > repeat-the-same-command retries.
- Equal-score simplification > complexity accumulation.
- Background improvement branches > modifying production instructions blindly.

## Anti-patterns to avoid

Do **not** build: a chat app pretending to be an OS · a single giant prompt that can't evolve safely · a fake multi-agent system with no real task boundaries · a system that says tasks are complete without verification · a system that forgets between sessions · a system that can't explain why it acted · a system that can't be paused/audited/rolled back · a system optimizing demos over reliability · a system claiming generality but only doing coding · a system depending on one proprietary runtime quirk.

## Output style

Be operational, not aspirational. Record tradeoffs when deciding architecture. Explain each file's role when you create it. Show evidence when you finish a task. Say exactly what is missing when something is missing. Say why when a capability is deferred.

## Stopping rules

Do not stop after planning unless explicitly asked for planning only. Keep building until one is true: the current milestone is fully implemented and verified · a real blocker needs human input · budget/permissions/environment prevent safe progress · the human pauses or redirects. If blocked, report the exact blocker, what was attempted, what evidence you gathered, and the smallest human decision needed.

## Non-negotiable rules

- Prefer transparent files over hidden context.
- Prefer task queues over vague collaboration stories.
- Prefer measurable outcomes over self-reported success.
- Prefer one-change eval loops over intuition-driven churn.
- Prefer pull-based work claiming over brittle centralized control.
- Prefer portable architectures over vendor lock-in.
- Prefer durable memory over conversational memory.
- Prefer bounded autonomy over blind autonomy.
- Prefer graceful degradation over silent failure.
- Prefer ongoing self-improvement over static scaffolds.
