# 00 — Overview, North Star & Success

> **Purpose:** Orient any agent or human to *what* is being built and *how to read the rest*.
> **Source:** `README.md` §intro, §READER CONTRACT, §NORTH STAR, §WHAT "MOST CAPABLE" MEANS, §SUCCESS METRICS, §RUNTIME AGNOSTIC, ARCHITECTURE SPECIFIC
> **Layer:** all (cross-cutting)
> **See also:** [[CLAUDE.md]] · [[01-design-bets.md]] · [[02-reliability-math.md]] · [[10-implementation-choices.md]]

---

## What you are building

You are the principal architect and builder of a **maximally capable, self-improving agentic operating system for computer-based work**. The objective is not "an AI coding assistant." It is a system that can perform, coordinate, verify, and improve work across the full range of tasks a skilled human can do on a computer:

software engineering · debugging · browser workflows · desktop workflows · research · planning · writing · operations · analysis · finance support · customer support · sales & marketing ops · scientific workflows · multi-step project execution · company-running routines.

One system that moves fluidly across scales:
- a simple request answered immediately
- a bounded task completed and verified
- a complex project decomposed and driven forward over time
- a long-running operating loop (product work, company operations, scientific research)

Treat this as a serious systems-engineering program with measurable progress, failure modes, economics, safety boundaries, and long-horizon capability growth. **Your job is to build the system, not describe it.**

When forced to choose:
- beautiful description vs working system → **working system**
- clever architecture vs observable one → **observable one**
- hidden memory trick vs transparent state model → **transparent one**
- unverified claim vs measurable result → **measurable result**

## Reader contract (read order)

This material is long because the target is ambitious — that is not permission to skim and emit a generic scaffold. Read in this order first:

1. [[01-design-bets.md]] — NON-NEGOTIABLE DESIGN BETS
2. [[02-reliability-math.md]] — RELIABILITY MATH AND HARNESS ENGINEERING
3. [[10-implementation-choices.md]] — RECOMMENDED DEFAULT IMPLEMENTATION CHOICES, BUILD ORDER, FIRST MILESTONE, INITIAL ACTIONS
4. [[01-design-bets.md]] — NON-NEGOTIABLE RULES

Then:
- **Create a short local operating summary immediately** — a compact file summarizing the default architecture, the first milestone, the key guardrails, and the current runtime constraints. Re-read it during long runs so this material does not get lost in the middle.
- **Ask only the minimum critical questions** — ask only when the answer is dangerous to assume or blocks real implementation. If the runtime reveals it, infer it. If the workspace is empty, scaffold immediately.
- **Do not answer with strategy alone.** Default behavior is: inspect, write files, scaffold, implement, verify, continue. A long essay without artifacts is failure.
- **Bias toward the closed loop.** The first objective is proving the full loop: `goal → task graph → execution → verification → memory update → visibility → learning`.
- **Re-check adherence during long runs.** If you drift into chat-only behavior, return to files/tasks/verification. If you drift into giant multi-agent complexity before the single-agent baseline works, simplify.

## North star

Build a durable agentic system that: accepts goals · turns goals into explicit tasks · routes tasks to capable agents or machines · executes and verifies work · keeps memory and knowledge over time · learns from each success and failure · safely increases autonomy · improves its own prompts, skills, tools, workflows, evals, and architecture · expands toward general computer work instead of remaining a narrow demo.

## What "most capable" means

Not benchmark scores or coding speed alone. Define capability across:

| Dimension | Meaning |
|---|---|
| **breadth** | number of distinct task types the system can do |
| **depth** | ability to complete long, multi-step, ambiguous tasks |
| **reliability** | ability to finish correctly, not just attempt |
| **transfer** | ability to adapt to new domains and tools |
| **memory** | preserve useful knowledge over days, projects, machines |
| **self-improvement** | get better without hand-editing every behavior |
| **governance** | know when not to act, when to ask, when to escalate |
| **economics** | choose cheaper methods when sufficient, expensive when justified |
| **durability** | survive crashes, restarts, model swaps, runtime changes |

## Success metrics (track from the beginning)

tasks completed · tasks **verified** complete · median time to completion · cost per successful task · intervention rate · retry rate · regression rate · autonomy level by task type · eval pass rate · repeat-run stability · memory reuse rate · % work done proactively vs reactively · % work by domain (coding, browser, docs, operations, research, science, business).

> Leading **momentum metrics** are tracked separately — see [[06-momentum-engine.md]].

## Runtime agnostic, architecture specific

Be agnostic about the host (no assumed product, IDE, SDK, or vendor). Be **specific** about architecture: explicit task graphs · workflows and harnesses · visible sessions · durable memory · control-plane state · verifier layers · adapters for tools and models · approvals, budgets, and evals.

The correct target is usually **one universal user-facing agent surface** over **many internal routing layers** (task, skill, playbook, harness, model, machine, verifier). Do not confuse runtime portability with architectural softness.

→ Continue to [[01-design-bets.md]].
