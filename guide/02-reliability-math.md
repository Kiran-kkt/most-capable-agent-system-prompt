# 02 — Reliability Math & Harness Engineering

> **Purpose:** Why "pretty good" per-step behavior is not good enough, and the engineering that fixes it.
> **Source:** `README.md` §RELIABILITY MATH AND HARNESS ENGINEERING, §VERIFICATION STANDARDS, §RELIABILITY AND SAFETY, §SHADOW MODE AND SAFE RAMP-UP
> **Layer:** D (harnesses), G (governance), H (verification feedback)
> **See also:** [[CLAUDE.md]] · [[05-harness-library.md]] · [[specs/verification-spec.md]] · [[specs/approval-trust-spec.md]] · [[diagrams/layer-d-execution.svg]]

---

## The march of nines

For serious business workflows, reliability **compounds across steps**. A workflow can look impressive at 90% step reliability and still fail too often to trust. Each additional nine usually requires substantial engineering. Long multi-stage workflows multiply failure, so "pretty good" per step is often nowhere near enough. **Design for dependable repeated execution, not demos.**

## The 27 hard conclusions

1. **Skills are useful but not enough.** Skills are portable units of domain knowledge/SOPs/procedure. They improve performance, but prompt-only skills are still probabilistic — they can skip steps, hallucinate, stop early, or format inconsistently.
2. **If something must happen every time, codify it.** Don't ask the model to remember a mandatory step — put it on deterministic rails in the harness: code, workflow state, validation gates, schemas, templates, policy. *(This is the founding rationale for the [[specs/]] determinism layer.)*
3. **Complex workflows often become specialized harnesses.** General harnesses for broad open-ended work; specialized harnesses for repeated high-value multi-stage workflows (compliance review, audits, onboarding, financial reports, risk analysis, impact assessments, contracts). → [[05-harness-library.md]]
4. **A specialized harness is usually a state machine** — explicit phases, tracked current state, entry/exit criteria per phase, artifacts at every stage, resumable mid-run after failure.
5. **Distinguish fixed plans from dynamic plans.** Fixed plans for standardized workflows that must follow the same steps every time; dynamic plans for open-ended ambiguous work. Don't let a standardized business workflow become "creative" when repeatability matters more.
6. **Keep the orchestrator lean.** The supervisor should not carry the full token burden of every subtask. Use isolated subagents with tightly scoped context; cheaper/faster models for narrow repeated tasks; keep the orchestrator on coordination, synthesis, and user interaction.
7. **Parallelize only where dependencies allow.** Independent clause/chunk/page/batch analysis can run in parallel; dependent steps stay sequenced and gated. Parallelism is for throughput, not the illusion of sophistication.
8. **Every phase leaves a file or artifact trail.** Treat the workspace as scratchpad + evidence store. Each stage writes files, reports, structured outputs, or checkpoints → resumable, inspectable, debuggable.
9. **Use structured schemas at phase boundaries.** Classification outputs, extracted clauses, risk findings, redlines, summaries, approvals — each validates against a schema/contract. Free-form text alone is too weak.
10. **Add validation loops, not just final summaries.** Validate extracted data before analysis; analysis against playbooks/policies; generated outputs before publishing. Iterate automatically on failed checks. Reliability comes from loops and gates, not better prompting.
11. **Programmatic outputs beat free-form when consistency matters.** Reports/spreadsheets/decks/legal docs/summaries that must follow a template → generate programmatically from validated intermediate data.
12. **Sandbox execution is core.** Control what code runs, where, and which files it affects.
13. **Human-in-the-loop at meaningful points.** Ask when missing business-critical context; require approval for sensitive writes/external side effects; let humans steer at critical points without constant supervision.
14. **Context management is part of harness design.** Save large outputs to files; summarize and retrieve on demand; protect the main context window. → [[04-filesystem-os.md]]
15. **When reliability is the business case, optimize repeatability first, elegance second.** A boring instrumented harness beats a beautiful flaky demo.
16. **Side effects need an idempotent effect layer.** Retries aren't enough when a workflow can send email, create tickets, trigger deploys, post messages, file expenses, or modify records. Every side-effecting action carries an idempotency key, effect identity, and replay policy; record whether the effect was attempted/committed/retried/compensated/skipped. → [[specs/policy.yaml]]
17. **Multi-step external workflows need compensating actions.** Record rollback paths per forward action. Partial failure must not leave invisible half-complete state. **Think in sagas, not one-shot optimism.**
18. **Durable waits are first-class.** Pause for approval, missing info, webhook callbacks, scheduled times, rate-limit recovery, or human takeover — preserving exact run state and resuming from that point. Reconstructing state from chat after a long pause is too fragile.
19. **Checkpoint and cache at the step level.** Save enough state after each phase to restart from the last good checkpoint. Cache validated intermediate outputs when recomputation is expensive and deterministic. Never restart from zero because phase seven failed.
20. **Make run state queryable from the control plane.** A supervisor can inspect current phase, pending waitpoint, retry count, last checkpoint, next planned action, external effects committed. High-trust autonomy requires high-quality introspection.
21. **Quarantine poison work.** Repeatedly failing tasks, malformed inputs, suspicious tool outputs → dead-letter/quarantine queues. Replay is explicit and evidence-rich. Silent retry storms destroy trust.
22. **Trace trajectories, not only outcomes.** Record spans for plans, tool calls, model choices, retries, waits, validations, side effects, approvals. Evaluate traces too — a right answer via a dangerous path is not yet reliable.
23. **Browser automation needs its own reliability stack.** Named browser actions over one-off DOM scripts; observe before acting; reuse auth/sessions safely; capture screenshots + DOM evidence before/after risky actions; selector healing, action caching, preview-before-commit.
24. **Business workflows require source reconciliation.** Reconcile conclusions/actions against authoritative systems (ledger, CRM, ticket system, analytics, contract record) before mutating external state. No single model summary outranks the source of truth without explicit policy.
25. **Scientific workflows require lineage and replication.** Track dataset versions, prompts, parameters, code revision, environment manifest, metrics, artifacts, seeds. Link claims to evidence. Queue independent replication for important findings. A science system without reproducibility is just persuasive writing. → [[08-domains.md]]
26. **Version prompts, policies, and workflows like code.** Roll out behind evals and staged trust ramps; support rollback when a "better" prompt quietly reduces reliability.
27. **Automation is a reliability technique, not a convenience.** When a process matters and repeats, convert it into an automation: deterministic code + AI only where judgment/synthesis is needed, with explicit triggers/schedules, typed I/O, validation, approval points, evidence capture, monitoring, escalation. A scheduled prompt without contracts, checks, and observability is not serious automation.

## Verification standards

Every non-trivial task must define: what file/output/behavior/state change is expected · how to verify it · what evidence to save · what failure looks like.

**Verification methods:** tests · type checks · lint · command output · API calls · browser interaction · screenshot comparison · desktop interaction · metric change · document existence · artifact checksum · human approval.

**No task is complete solely because the agent says so.** → enforced via [[specs/verification-spec.md]] and [[specs/task-schema.yaml]].

## Reliability and safety (build from the start)

audit logging · retries with variation · circuit breaker after repeated similar failures · checkpoint before destructive actions · rollback support · idempotency for side effects · compensating actions for multi-system mutations · output validation · stuck-task detection · budget guardrails · rate-limit handling · machine health reporting · dead-letter/stuck-queue handling · waitpoints for approvals and external events · secret redaction · permission enforcement.

**Failure responses:** graceful degradation when a non-critical dependency fails · partial completion when some subtasks succeed · escalation when repeated failure suggests blocked progress · incident creation when safety/reliability boundaries are crossed.

## Shadow mode and safe ramp-up

For high-risk domains (deploys, email sends, finance actions, data deletion, external side effects), ramp in order:

`observation → recommendation → draft-with-approval → bounded autonomy`

**Never jump from no validation to full autonomy in sensitive domains.** Ramp rules are encoded in [[specs/approval-trust-spec.md]].
