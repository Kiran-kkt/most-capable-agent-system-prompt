# Determinism Specs — Deterministic Rails

> **Purpose:** Turn the prompt's most safety- and reliability-critical guidance from *prose an LLM may skip* into **deterministic rails** an implementer can load and enforce in any runtime.
> **Source rationale:** `README.md` §RELIABILITY MATH #2 — *"If something must happen every time, codify it… Put it on deterministic rails in the harness. Enforce it in code, workflow state, validation gates, schemas, templates, or policy."*
> **See also:** [[../CLAUDE.md]] · [[../03-architecture-layers.md]] · [[../02-reliability-math.md]]

---

## The contract

Each critical subsystem ships **three artifacts**:

1. **A `*-spec.md`** — prose rationale, the decision logic in human-readable form, and tradeoffs. Explains *why*.
2. **A `*.yaml` / schema** — the machine-readable rails: typed records, decision tables, thresholds. Defines *what happens*, deterministically.
3. **A decision table inside the YAML** — total over its input space (no undefined `(input) → output` gaps), so behavior is fixed rather than improvised.

The `.yaml` files are **runtime-agnostic configuration**, not code for a specific stack. An implementer loads them and the behavior is determined; the model is consulted only for the genuinely open-ended judgment the table delegates to it (and even then, within typed bounds).

## What is on rails (and which layer it belongs to)

| Spec | Subsystem | Layer | Why it must be deterministic |
|---|---|---|---|
| [[memory-spec.md]] + [[memory-schema.yaml]] | Memory system | **F** | Which tier a fact lands in, and episodic→semantic promotion, must be repeatable — not vibes. |
| [[model-routing-spec.md]] + [[model-routing.yaml]] | Model router & economics | **F** | Cost and capability depend on routing the *same* task class to the *same* tier every time. |
| [[tool-selection-spec.md]] + [[tool-selection.yaml]] | Tool adapters & selection | **F** | Intent→capability→adapter mapping and deny-first for destructive categories cannot be left to chance. |
| [[approval-trust-spec.md]] + [[policy.yaml]] | Governance, policy & trust | **G** | Risk tiers, approval-before-dispatch, trust promotion, idempotency/compensation are safety boundaries. |
| [[verification-spec.md]] + [[task-schema.yaml]] | Task contract & verification | **C** (cross-cut) | "No task complete without a passing check" must be a schema-level gate, not an honor system. |

## How specs relate to the prose guide

The guide modules ([[../03-architecture-layers.md]], [[../02-reliability-math.md]], etc.) explain the doctrine and link **into** these specs at the exact decision points. The specs are the enforceable distillation; the guide is the context. When they appear to disagree, the spec's decision table is authoritative for *behavior*, and the spec `.md` records the *reason*.

## Determinism integrity rules

- Every decision table declares a `default` row so the input space is total.
- Thresholds are explicit numbers with units, not adjectives.
- Model IDs, tier names, capability IDs, and risk-tier names are stable identifiers referenced across specs.
- Changes to `policy.yaml` (approvals/trust/security) require the stronger review gate described in [[../09-evals-and-learning.md]] §Self-improvement targets.
