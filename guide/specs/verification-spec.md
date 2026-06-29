# Verification — Deterministic Spec (Layer C, cross-cutting)

> **Source:** `README.md` §VERIFICATION STANDARDS; design bet #5 (verification is a separate concern); core principle #5 (verification-first completion).
> **Machine-readable rails:** [[task-schema.yaml]]
> **See also:** [[../02-reliability-math.md]] · [[../03-architecture-layers.md]] · [[../diagrams/layer-c-task-engine.svg]] · [[policy.yaml]]

---

## Why this is on rails

"Nothing is done until the system runs the checks that prove it is done." If completion is self-reported, the system lies to itself and to the user. So **completion is a schema-level gate**, not an honor system: a task may become `verified` only when a check in its `verification_plan` has passed and evidence is recorded ([[task-schema.yaml]] › `lifecycle_gates`).

## Separation of concerns (design bet #5)

The same unverified step must **not** both produce and certify a result. Prefer:

`planner / executor → verifier → reviewer / approval`

For `risk_level: high`, the **reviewer must differ from the owner** (enforced by `high_risk_review` gate). Use a dedicated skeptical evaluator for browser/desktop flows (impl choice #20) — builders systematically overestimate completeness.

## Every non-trivial task must define

1. **Expected** — what file / output / behavior / state change is expected.
2. **How to verify** — which method(s) below.
3. **Evidence** — what evidence must be saved (artifact refs on the task record).
4. **Failure** — what failure looks like.

## Verification method catalog

`tests` · `type_check` · `lint` · `command_output` · `api_call` · `browser_interaction` · `screenshot_comparison` · `desktop_interaction` · `metric_change` · `document_existence` · `artifact_checksum` · `human_approval`.

A `verification_plan` references one or more of these with concrete pass/fail criteria. Free-form "looks done" is not a method.

## The completion gate (deterministic)

```
verified  ⟺  (∃ check ∈ verification_plan : check.passed)  ∧  (evidence ≠ ∅)
```

- No `verification_plan` → task cannot be dispatched.
- No passed check → task cannot be marked `verified`.
- Evidence empty → task cannot be marked `verified`.

## Validation loops, not just final summaries (reliability #10)

Validate **at phase boundaries**, not only at the end: validate extracted data before analysis · validate analysis against playbooks/policies · validate generated outputs before publishing. On a failed check, iterate automatically within retry policy ([[model-routing.yaml]] › `retry`), then escalate.

## Trajectory evaluation (reliability #22)

Evaluate the **trace**, not only the outcome: a right answer reached through a dangerous path is not yet reliable. Verification feeds the eval engine and gap classifier in [[../09-evals-and-learning.md]].
