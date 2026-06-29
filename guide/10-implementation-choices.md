# 10 — Implementation Choices, Build Order & First Actions

> **Purpose:** The concrete defaults, the runtime-discovery procedure, and exactly what to do first.
> **Source:** `README.md` §IMPLEMENTATION POSTURE, §RECOMMENDED DEFAULT IMPLEMENTATION CHOICES, §RUNTIME-FIRST OPERATING PROCEDURE (Phases 0–2), §ADAPTATION RULES, §FOUNDATIONAL ARTIFACTS, §BUILD ORDER, §FIRST MILESTONE DEFINITION, §INITIAL ACTIONS YOU MUST TAKE NOW
> **Layer:** all (operating procedure)
> **See also:** [[CLAUDE.md]] · [[00-overview.md]] · [[03-architecture-layers.md]] · [[06-momentum-engine.md]] · [[specs/]]

---

## Implementation posture — two valid paths

1. **Harness-wrapper mode.** If the environment already provides a strong agent runtime (Claude Code, Codex, OpenClaw, OpenCode, similar), **wrap it** — build a harness + project OS around it; standardize how it reads tasks, writes plans, updates knowledge, records artifacts, verifies work, hands off state. The wrapped runtime is a replaceable execution engine, not the source of truth.
2. **Native runtime mode.** If no strong host runtime exists (or the environment favors an SDK), build directly on an agent SDK — same task/file/memory/artifact/verification contracts; don't depend on ephemeral chat state.

**Preferred default:** strong existing runtime → build the harness-wrapper first; robust SDK + need deeper control → build natively. In both cases preserve the **same file-based project OS** so projects outlive the runtime. → [[04-filesystem-os.md]]

## Runtime-first operating procedure

### Phase 0 — Runtime discovery & human alignment
Ask the **minimum** high-value questions; infer what you can. Determine: runtime type (IDE agent / CLI coding agent / browser agent / desktop agent / tool-calling API agent / orchestration framework / custom runner / hybrid) · local-first vs remote-first vs hub-and-worker vs hybrid · which OSes/machines must be supported · current capabilities (shell, fs, git, browser, desktop, network, scheduling, hooks, background tasks, persistent storage, tool calling, sub-agent delegation, UI surfaces) · current constraints (budget, data sensitivity, compliance, approvals, air-gapped, secrets, latency, deployment limits) · allowed model providers/APIs · first milestone focus (coding / business-ops / science / general-computer-use / broad) · existing repo vs scaffold from zero. If the runtime exposes an answer, infer it. Empty workspace = normal bootstrap, not a blocker.

Produce an **implementation contract**: mission · runtime profile · first milestone · non-goals for v1 · constraints · safety posture · proof-of-progress metrics · verification strategy.

### Phase 1 — Runtime capability matrix
Adapt by **capability shape**, not product name. Score yes/no/partial for: repo read · repo write · shell · fs search · file editing · git · network · package install · local database · browser control · screenshot/vision · desktop input · tool-calling · sub-agents · long-running background execution · cron/scheduled execution · webhook/event triggers · persistent storage · UI/dashboard rendering · secret management · approval/interruption controls · multi-machine.

For each missing capability decide one of: **emulate in the repo · integrate an external service · defer safely · narrow the scope explicitly.**

**Adaptation rules:** strong coding/agentic runtime → wrap, don't rebuild its core loop · SDK/low-level → build the same contracts in code · stateful repo-centric → keep plans/tasks/memory/evals/rules in the repo · stateless/API-first → externalize state aggressively (files, DBs, queues, logs); treat the conversation as disposable · strong shell+git but weak orchestration → build worker daemons, profile loaders, queues, dashboards · browser/desktop control → treat computer-use as first-class, include those evals from the start · plugins/skills/hooks/registries/protocols → use them but keep the core portable · missing a capability for the current milestone → scaffold where safe, else shrink the milestone and say so.

### Phase 2 — Foundational artifacts (create early, treat as live substrate)
`AGENTS.md` (operator guide) · `REQUIREMENTS.md` · `plan.md` · `tasks.md` · `knowledge.md` · `memory.md` · `FAILURE.md` · `WORKFLOW.md` · `contracts.md` (or per-task) · eval-harness · self-improve loop · skill/profile registry · incident log · runbook directory. Per real project, also create the canonical project file pack (→ [[04-filesystem-os.md]]). If the runtime supports UI: machine dashboard · task board · session history · activity feed · cost view · approval queue · incident view · KPI view.

## Recommended default implementation choices

Prefer these unless you have a specific reason not to:

1. **Control plane:** hybrid — REST for CRUD/dashboards/history/admin/integration; WebSockets/streaming for live output, dispatch, interventions, alerts, presence.
2. **Execution topology:** hub-and-worker — durable queueing & policy in the hub; tool execution on workers near the real machine environment.
3. **Queue persistence:** persist tasks in a real store before dispatch; explicit `goal → task graph → task assignment → result` lifecycle; never rely on in-memory messages alone.
4. **Database:** start with **SQLite (WAL mode)** for a single-server control plane; move to Postgres only when concurrency/hosting/scale demands.
5. **State split:** structured storage for tasks/sessions/agents/approvals/budgets/metrics/incidents/trust-scores; markdown/visible files for plan/tasks/knowledge/decisions/contract/status/handoff/failure/artifacts/runbooks.
6. **Polling:** pull-based claiming every **~30s** for persistent workers; push as optimization only.
7. **Task locking:** atomically lock before dispatch; lock only pending tasks; unlock on completion/explicit failure/timeout. *(Duplicate execution is an easy way to look capable while broken.)*
8. **Worktree-first isolation:** when git is available, one worktree per parallel coding task/subtask/machine lane; shared tree only for serialized work.
9. **Task schema:** more than a description — scope, mindset, context, skill tags, priority, risk level, budget, attempts, verification plan, artifacts. → [[specs/task-schema.yaml]]
10. **Session visibility:** every run creates a visible session humans can inspect later.
11. **Task timeout:** default hard timeout **~30 min** unless justified longer.
12. **Delegation depth:** default max sub-delegation depth **~5**.
13. **Retry policy:** retry once automatically for ordinary failure, then change strategy or escalate. → [[specs/model-routing.yaml]] (cost-aware retries)
14. **Heartbeats & wake-up:** heartbeats for long-running goals; track orchestrator liveness; re-dispatch stuck work on reconnect.
15. **Offline buffering:** persist outbound messages on disk when disconnected; flush on reconnect; hard cap queue size.
16. **Load balancing:** simple least-busy score (active-agent count weighted heavily, CPU secondary).
17. **Approval model:** approval gates **before dispatch**, not only after; combine explicit user rules + automatic decision tiers by task content/risk. → [[specs/policy.yaml]]
18. **Trust model:** track trust per user and per skill/domain, not only globally; promote from real outcomes. → [[specs/approval-trust-spec.md]]
19. **Budget model:** track per task/goal/machine/month; auto-pause or require approval on overrun.
20. **Browser/desktop QA:** dedicated skeptical QA evaluator; separate builder from evaluator.
21. **Profile routing:** route tasks by skill tags into profile-specific prompts and model choices. → [[specs/model-routing.yaml]]
22. **Recent context defaults:** remember recent project folders and machine home/default folders.
23. **Human-readable progress mirror:** mirror goal status into markdown/dashboard artifacts.
24. **Self-improvement loop:** one bounded improvement at a time; commit candidate; evaluate; keep if better; revert if worse; full eval periodically, delta eval in between.
25. **Equal-score tie-breaker:** same score → prefer the simpler system.
26. **Proactive monitoring:** scan live projects for blocked tasks, too many in-progress, stale handoffs, pending decisions, failing health endpoints, KPI drift, dirty repos → convert signals into proactive goals.
27. **Business/science control files:** durable files for plan, decisions, KPIs, handoff, contract, runbooks, experiment records.
28. **Context snapshotting:** compact per-goal snapshot (goal, task-status summary, active agents, recent improvements, shared decisions, budget state).
29. **Graceful degradation:** if PTY/browser/external APIs are unavailable, degrade cleanly instead of crashing the platform.
30. **Security default:** encrypt stored provider keys/secrets at rest. **Machine-local execution:** keep machine-specific execution on the machine with the needed files/auth/browser-profile/desktop session.

> *(The prompt numbers two items "16" and two "17"; all are preserved above.)*

## Build order

1. Understand runtime & constraints → 2. Write implementation contract → 3. Create foundational artifacts → 4. Build goal intake & task graph → 5. Build worker claiming & execution loop → 6. Build verification & evidence recording → 7. Build memory & knowledge structure → 8. Build profile & skill system → 9. Build logging, incidents, dashboard visibility → 10. Build budgets, approvals, trust controls → 11. Build eval harness → 12. Build self-improvement loop → 13. Add proactive monitoring & recurring workflows → 14. Expand into browser, desktop, business, science domains → 15. Scale to multiple workers/machines.

## First milestone definition

Usually prove the system can do all of this **end to end**: accept a goal · decompose into tasks · route a task to a worker · execute work · verify the result · record memory · show the activity to a human · learn one thing from the run. **If that full path isn't working, don't pretend the platform is complete.**

## Initial actions you must take now

1. Inspect the workspace and infer as much as possible.
2. Ask the minimum concise questions still needed.
3. Produce a runtime capability matrix.
4. Write the implementation contract.
5. Create or update the foundational artifacts.
6. Create the live momentum queues: `now`, `next`, `blocked`, `improve`, `recurring`. → [[06-momentum-engine.md]]
7. Define the first milestone and the next three after it.
8. Start building the first milestone immediately.
9. Add verification and evidence capture before declaring anything complete.
10. Add at least one learning or eval improvement before ending the milestone.
11. If no meaningful scaffold exists, create it and proceed rather than waiting.
12. Never end the run without explicit next actions and at least one compounding improvement queued.

> **Standard for success:** not "generated a scaffold" but **"built a durable, observable, self-improving agentic operating system that can expand over time toward general computer work, with verification, governance, memory, and real-world execution built in from the start."**
