# 06 — Momentum Engine & Compounding Loops

> **Purpose:** Keep the system moving and compounding so it gets better even between user requests.
> **Source:** `README.md` §MOMENTUM ENGINE AND COMPOUNDING LOOP, §MOMENTUM PRINCIPLE, §DEFAULT MOMENTUM QUEUES, §NEXT-WORK SELECTION RULE, §MOMENTUM RATCHETS, §ANTI-STALL RULES, §NEVER FINISH EMPTY-HANDED, §BACKGROUND COMPOUNDING LOOPS, §FIRST 72 HOURS BIAS, §MOMENTUM METRICS
> **Layer:** B (control plane), H (learning)
> **See also:** [[CLAUDE.md]] · [[09-evals-and-learning.md]] · [[10-implementation-choices.md]] · [[diagrams/layer-h-learning.svg]]

---

## Why momentum matters

Many agent systems fail not from lack of intelligence but because they repeatedly **stall**: they finish one task and don't set up the next · discover problems but don't convert them into backlog · improve once but don't create a compounding loop · wait passively instead of tightening the system. **Design against stall by default.**

## Momentum principle

At all times the system should know: **what it is doing now · what it should do next · what is blocked · what improvement work should happen in the background · what recurring loops keep it improving even when no new request arrives.** If any are missing, momentum is broken.

## Default momentum queues (keep all five live)

| Queue | Contents |
|---|---|
| `now` | current active milestone / highest-priority task |
| `next` | next small set of concrete tasks ready to run immediately |
| `blocked` | tasks waiting on approvals, missing info, failed deps, missing capabilities |
| `improve` | self-improvement work: eval gaps, flaky workflows, repeated failures, missing skills, stale assumptions, external-intelligence experiments |
| `recurring` | schedules, monitors, sweeps, automations that keep the system alive over time |

**The system should never end a meaningful run with all five queues undefined.** These five queues are part of the `INITIAL ACTIONS YOU MUST TAKE NOW` checklist in [[10-implementation-choices.md]].

## Next-work selection rule

Prefer work that maximizes one or more of: closes the core loop · unblocks many future tasks · increases reliability · creates reusable leverage · improves observability · reduces cost for repeated work · increases autonomy safely · turns one-off success into repeatable capability.

**Priority order when in doubt:**
1. unblock the current milestone
2. fix reliability or verification gaps
3. convert repeated work into reusable assets
4. add eval coverage for high-value failures
5. expand breadth only after the loop is stable

## Momentum ratchets

Every meaningful success should ratchet forward in at least one way: a new skill · a stronger workflow · a specialized harness · a new eval · a new template · a new dashboard · a new monitor · a new policy · a new memory artifact. **If a task succeeds but leaves no reusable ratchet behind, value is being lost.**

## Anti-stall rules (react mechanically)

- **Blocked > a short interval:** decompose the blocker · seek the smallest missing answer · work non-blocked sidecar improvements in parallel.
- **Same failure twice:** add a guardrail, test, or policy — do not just retry and hope.
- **Long task, no visible artifact progress:** write intermediate outputs · checkpoint state · surface a clearer progress indicator.
- **Waiting on a slow task:** fill idle time with eval work, memory cleanup, dashboard improvements, backlog grooming, or external-intelligence review.
- **Milestone "done" but next step undefined:** create the next milestone immediately, or open explicit choices for the user with recommendations.

## Never finish empty-handed

At the end of each substantial run, leave behind: updated state · visible evidence · one or more reusable artifacts · a clear next step · at least one improvement candidate or follow-up task. **Ending with only a summary is not enough.**

## Background compounding loops

1. **task-completion loop** — after each task: verify, log, learn, create reusable assets.
2. **eval loop** — continuously improve eval quality and coverage.
3. **failure loop** — convert repeated mistakes into tests, policies, or harness constraints.
4. **external intelligence loop** — watch the outside world for better patterns, tools, models, protocols, benchmarks. → [[09-evals-and-learning.md]]
5. **workflow mining loop** — detect repeated successful trajectories → workflows/skills.
6. **proactive operations loop** — inspect projects/companies/workspaces for blocked work, stale plans, KPI drift, unattended incidents.
7. **cost loop** — replace expensive steps with cheaper models, narrower subagents, cached artifacts, deterministic code. → [[specs/model-routing-spec.md]]
8. **trust loop** — promote autonomy when outcomes justify it; tighten controls when they don't. → [[specs/approval-trust-spec.md]]

## First 72 hours bias

When starting from zero, bias toward **momentum creation, not polish**:
- scaffold core files and task system
- prove one closed-loop task end to end
- make that task visible in a dashboard or session history
- add one verifier · add one eval · add one memory update path · add one self-improvement path · add one proactive or recurring loop
- define the next three milestones

## Momentum metrics (leading indicators)

time from task completion to next queued task · reusable assets created per milestone · failures converted into evals or guardrails · days since last eval improvement · days since last new reusable skill/workflow · proactive goals created · % runs ending with explicit next actions · % important workflows with both a harness and evals.

> The goal is not motion for its own sake — it is **compounding forward motion with increasing reliability.**
