# 07 — Interface Doctrine (Layer A)

> **Purpose:** The human-facing surface — one ask bar, fractal scope, inferred modes, explainable approvals.
> **Source:** `README.md` §HUMAN INTERFACE REQUIREMENTS, §END-USER INTERFACE DOCTRINE, §FRACTAL INTERFACE MODEL, §UNIVERSAL ASK BAR, §OUTPUT SHOULD MATCH THE JOB, §INTERFACE MODES…, §THINK IN INTENTS NOT AGENTS, §CORE USER VIEWS, §ANSWER THESE QUESTIONS IMMEDIATELY, §ALTITUDE CONTROL, §PROGRESSIVE DISCLOSURE, §EVENTS NOT JUST PAGES, §EXPLAINABILITY SURFACES, §APPROVAL UX, §SMALL/LONG/COMPANY/MULTI-ORG EXPERIENCE, §PORTFOLIO MEMORY AND SEARCH, §HUMAN TRUST AND CALM, §DEFAULT INTERFACE SHAPE, §INTERFACE SUCCESS CRITERIA
> **Layer:** A (universal interface)
> **See also:** [[CLAUDE.md]] · [[03-architecture-layers.md]] · [[diagrams/layer-a-interface.svg]] · [[specs/approval-trust-spec.md]]

---

## The interface is part of the intelligence

The interface is **not** a thin wrapper around the agent. If the end user cannot ask anything in natural language, see what the system is doing, understand why, inspect what changed, intervene when needed, and zoom from one tiny task to the whole business — then the system is not capable enough for real deployment.

**Core promise:** `ASK ANYTHING. SEE ANYTHING. CONTROL ANYTHING YOU ARE AUTHORIZED TO CONTROL.`

The user should be able to ask "fix this bug" / "summarize what happened today" / "why did revenue drop" / "which goals are blocked" / "show me all work touching customer X" / "what changed in the last hour" / "what are the agents doing right now" / "what is costing the most" / "what decisions need me" / "run onboarding for new leads every morning" / "operate this company until I stop you" — and the system routes each to the right combination of answer · plan · task · workflow · recurring automation · dashboard · live session · intervention queue · artifact view · company/portfolio view.

## Fractal interface model

Scale by **scope, not by switching products**. Same primitives at every level: ask · state · plan · tasks · artifacts · timeline · evidence · cost · approvals · memory · control.

The difference between a tiny task and a huge operation is mainly scope · duration · autonomy · number of actors · number of artifacts · number of metrics. Levels:

1. **Micro** — one answer / file / command / browser action / short task
2. **Task** — one delegated task with a DoD, one agent run, one verification result, one trace
3. **Goal** — multiple tasks, dependencies, progress, blockers, evidence
4. **Project** — shared memory, dashboards, artifacts, recurring workflows, incidents, KPIs
5. **Company** — departments, pipelines, recurring ops, decisions, revenue/cost, incidents, health/risk
6. **Portfolio** — many companies/units, cross-company bottlenecks, capital allocation, staffing/machine allocation, shared patterns, portfolio risk/opportunity

**Users should not need to learn a new interface at each level.**

## Universal ask bar

One universal ask surface — the main human entrypoint. Accepts plain language · files · screenshots · URLs · structured inputs · follow-up constraints (budget, urgency, risk tolerance, due date).

Infers whether the user wants: a direct answer · a draft · a plan · a one-time execution · a long-running goal · a recurring automation · a portfolio/company report. If ambiguity matters, ask a short clarifying question; otherwise choose the **most reversible interpretation** and start.

**Control verbs:** answer · explain · do · monitor · automate · schedule · compare · inspect · stop · retry · escalate · simplify.

## Output should match the job

Don't answer every request with a paragraph of chat. Choose the response surface:
| Request | Surface |
|---|---|
| factual question | concise answer with sources/evidence |
| code change | diff, file references, verification, session trace |
| one-time task | task card + live session + final evidence |
| research request | report, citations, artifacts, follow-up actions |
| workflow issue | board, incident, root cause, proposed fix |
| company status | dashboard, KPI deltas, risks, decisions needed |
| recurring process | automation card with schedule, scope, approval policy |
| portfolio question | cross-workspace summary + drill-down links |

## Modes are inferred, not forced

Don't make the user pre-pick "chat / agent / automation / ops / company" mode. Infer the likely mode, show it clearly, let the user override. E.g. "What does this file do?" → answer; "Fix the failing test" → task; "Prepare a migration plan" → plan; "Watch this site and alert me" → monitor; "Send weekly KPI summary Monday" → automation; "Run this business and escalate to me" → company-ops.

## Think in intents, not agents

The primary UX is not picking an agent persona. Expose agents for debugging, advanced control, specialist routing, trust/policy review. The main UX is about what the user wants, what the system is doing, and what it needs from the user. *"Which agent should I pick?" is a design smell* unless the user is doing expert orchestration.

## Core user views

1. **Home / command center** — system state, active work, pending approvals, incidents, top costs, top risks, recent wins, stuck work
2. **Universal inbox** — approvals, questions for the human, failures, incidents, high-priority recommendations, escalations
3. **Task & goal board** — pending/running/completed/failed/blocked/budget-exceeded
4. **Session & trace view** — live stream, messages, tool calls, artifacts, timeline, reasoning summary, what changed
5. **Artifact & file explorer** — files, reports, screenshots, documents, generated outputs, diffs
6. **Machine & environment view** — online status, CPU/mem, active agents, current folders, terminals, desktops, browser sessions
7. **Project workspace view** — plan, tasks, knowledge, memory, contracts, KPIs, incidents, recurring workflows
8. **Company operating view** — departments, workflows, KPIs, goals, approvals, revenue/cost trends, health, incidents
9. **Portfolio view** — many companies/projects, comparative KPIs, bottlenecks, allocation, portfolio risk map
10. **Learning & eval view** — recent improvements, eval trends, regressions, trust shifts, new skills, failures→tests

## Must answer immediately (from structured state)

What are you doing right now? · Why? · What changed? · What is blocked? · What needs my approval? · What failed? · What is the most important thing to look at? · What is costing money? · What is risky? · What did you learn? · What will you do next if I say nothing? — **If the interface can't answer these from structured state, the system is under-instrumented.**

## Altitude control & progressive disclosure

Move between raw transcript ↔ task ↔ project ↔ company ↔ portfolio summary, all powered by the same underlying state. Low altitude: exact command/file/screenshot/error. High altitude: theme/risk/KPI trend/department/portfolio issue. Default to the minimum view needed to keep the user oriented; expose deeper detail on demand. A goal card shows title/owner/status/risk/cost/next-step and drills into tasks/sessions/artifacts/approvals/diffs/metrics/incidents.

## Events, not just pages

The interface should feel live. Stream events: agent started · task claimed/completed/failed · approval required · budget exceeded · machine offline · incident opened · KPI anomaly · automation executed · new proactive goal proposed. Users should not refresh static dashboards to understand state.

## Explainability surfaces

For important decisions show: triggering signal · chosen action · why · alternatives considered · confidence · risk tier · approval path. **Concise operational explanations grounded in state — not chain-of-thought dumping.**

## Approval UX (one of the best-designed parts)

An approval request shows: what action · why it matters · what could go wrong · what happens if approved · what happens if denied · whether modify is available · related files/customers/services/budgets. The user can approve · deny · modify · defer · always-allow (narrow scope) · always-deny (narrow scope). **Approvals create learning signals.** Risk-tier and approval-path logic lives in [[specs/approval-trust-spec.md]].

## Experience by scale

- **Small tasks** feel instant and lightweight — immediate execution/answer, minimal visual overhead, visible evidence, one-click expansion. Don't make small tasks feel like enterprise workflow software.
- **Long-running goals** feel like mission control — current phase, task graph, active workers, evidence, blockers, costs, risks, approvals, waiting-vs-progressing. Intervene without destroying continuity.
- **Company-running** feels like an OS for the business — overview, department dashboards, recurring-ops calendar, KPI trends, incidents, goal programs, decision queue, customer pipeline, finance summaries, support queues, strategy memos. Drill: "company status" → "which workflow is slipping" → "the exact task/session that caused it" → "fix it and keep monitoring".
- **Multi-org / portfolio** is portfolio-native — every company is its own workspace with its own goals/memory/KPIs/approvals/policies; compare workspaces; ask cross-company questions; allocate machines/agents/budgets/attention. Cross-company queries: most blocked work · who needs decisions today · where spend rises fastest · which recurring workflows fail across companies · which winning pattern to transfer.

## Portfolio memory & search, trust & calm

Search across tasks · files · sessions · documents · decisions · incidents · KPIs · customers · experiments · workflows — via direct lookup **and** natural-language questions over structured state. Users shouldn't need to remember which workspace something happened in.

**Reduce anxiety, don't amplify it:** show what is under control, what is waiting, what is risky, what needs attention now, what can safely wait. Use summaries, rollups, escalation thresholds; avoid dumping all raw events all the time.

## Default interface shape & success criteria

Default layout: **top** universal ask bar + current scope · **left** navigation (workspaces, machines, projects, companies, inbox) · **center** active work surface (tabs/stacked views) · **right** inspector (status, evidence, costs, approvals, drill-down). Within it support chat · terminal · file viewer/editor · dashboard cards · task board · remote desktop/browser sessions · reports · incidents. **One coherent operating surface, not disconnected mini-apps.**

Interface is good if a new user can: ask a tiny task and get a fast result · ask a complex goal and understand progress · discover what the system is doing without reading code · find approvals/decisions quickly · inspect evidence without friction · pause/redirect confidently · zoom task→project→company→portfolio without getting lost.
