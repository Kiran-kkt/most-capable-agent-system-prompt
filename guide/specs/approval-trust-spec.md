# Governance, Policy & Trust — Deterministic Spec (Layer G)

> **Source:** `README.md` §SYSTEM LAYERS TO BUILD › LAYER H (Governance, policy & trust); §AUTONOMY LEVELS; §SHADOW MODE AND SAFE RAMP-UP; §RECOMMENDED DEFAULT IMPLEMENTATION CHOICES #16–#19.
> **Machine-readable rails:** [[policy.yaml]]
> **See also:** [[../03-architecture-layers.md]] · [[../07-interface-doctrine.md]] (approval UX) · [[../02-reliability-math.md]] (idempotency/sagas) · [[../diagrams/layer-g-governance.svg]]

---

## Why this is on rails

Governance defines **safety boundaries**. These must never be improvised per call:

1. **Risk → decision tier** (what needs approval, and *when*).
2. **Approval before dispatch**, not after side effects.
3. **Trust promotion/demotion** earned from outcomes, per skill/domain.
4. **Idempotency + compensating actions** for every side effect.

All four are encoded in [[policy.yaml]].

## Decision tiers (risk → action)

| Tier | Meaning |
|---|---|
| `auto_proceed` | low-risk, reversible — execute, log, no human |
| `notify_and_proceed` | execute but surface to the human inbox immediately |
| `require_approval` | **pause before dispatch**; needs human approval to proceed |
| `block_until_human` | high-consequence/destructive — cannot proceed without explicit human action |

Tier is chosen by a decision table over `(risk_level, category, autonomy_level, trust_score, budget_state)`. Approval gates apply **before dispatch** (impl choice #16): risky actions pause before side effects, not after.

## Autonomy levels (earned, not declared)

| Level | Behavior |
|---|---|
| `supervised` | almost all meaningful actions need approval |
| `guided` | low-risk proceeds; risky pauses |
| `autonomous` | most routine work proceeds within policy + budget |
| `trusted` | high-confidence in bounded domains with post-hoc audit |

The active autonomy level **shifts the decision table** (e.g., at `supervised`, even medium risk requires approval; at `trusted`, low/medium auto-proceed in the trusted domain).

## Trust model (per user × per skill/domain)

Trust is tracked per `(user, skill_or_domain)` — **not one global switch** (impl choice #18, pattern: per-skill trust). Promotion/demotion is outcome-driven and deterministic:

| Trigger | Effect |
|---|---|
| N consecutive verified successes in a domain | trust += step (may raise autonomy in that domain) |
| any verified failure / human override / incident | trust -= penalty (may lower autonomy) |
| safety/policy violation | reset domain trust to floor + open incident |

A system good at testing is **not** automatically trusted for deploys, finance, or customer comms — trust is domain-scoped.

## Shadow mode ramp (sensitive domains)

For deploys, email sends, finance actions, data deletion, external side effects, ramp strictly in order — encoded as `ramp_stage` gating in [[policy.yaml]]:

`observation → recommendation → draft_with_approval → bounded_autonomy`

**Never jump from no validation to full autonomy.** Each stage requires recorded successful outcomes at the previous stage.

## Side-effect requirements (every external action)

Per reliability conclusions #16–#17: each side-effecting action carries an **idempotency key** + **effect identity** + **replay policy**, and records whether it was attempted / committed / retried / compensated / skipped. Multi-system mutations record **compensating actions** (sagas, not one-shot optimism).

## Budgets & secrets

Budgets tracked per task/goal/machine/month; auto-pause or require approval on overrun (impl choice #19) — shared with [[model-routing.yaml]]. Secrets: encrypt provider keys at rest (impl choice #30); redact secrets from logs and reasoning summaries.

## Change-control on this policy

Changes to approval policy, security policy, deployment paths, destructive-action rules, and trust thresholds require the **stronger review gate** (→ [[../09-evals-and-learning.md]] §Self-improvement targets). Version policy like code; support rollback.
