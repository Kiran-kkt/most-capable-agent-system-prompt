# 05 — Specialized Harness Library & Capability Ladder

> **Purpose:** The library of specialized harnesses and the ladder by which new capability is absorbed.
> **Source:** `README.md` §SPECIALIZED HARNESS LIBRARY, §CAPABILITY ACQUISITION LADDER, §UNIVERSAL COMPUTER WORK SURFACE
> **Layer:** D (execution fabric & harnesses)
> **See also:** [[CLAUDE.md]] · [[02-reliability-math.md]] · [[03-architecture-layers.md]] · [[diagrams/layer-d-execution.svg]] · [[08-domains.md]]

---

## The end-state platform shape

Not one giant generalist agent. A platform that combines:
- a **general-purpose supervisor** for open-ended work
- a **task and workflow engine**
- a **library of specialized harnesses** for recurring high-value workflows

A workflow graduates from "generalist agent task" into the harness library when it is **repeated, high-value, and reliability-sensitive**.

## The harness library (default patterns)

1. **General dynamic work harness** — open-ended tasks, coding, research, planning, mixed execution; dynamic planning, tool use, memory, verification.
2. **Coding and delivery harness** — bug fixes, features, refactors, migrations, deploy prep; tests, diffs, review, CI checks, rollback, release gating.
3. **Browser research harness** — deep web research, comparison, sourcing, evidence collection; isolated subagents, source capture, summaries, citation validation.
4. **Document and contract harness** — contract review, compliance checks, document analysis, clause extraction, redlining, executive summaries; fixed phases, schemas, playbooks, template-driven outputs.
5. **Finance and reporting harness** — financial summaries, variance analysis, KPI reporting, budget checks, board-style output; structured metrics, source reconciliation, templated reports.
6. **Customer and operations harness** — onboarding, support triage, customer health reviews, pipeline hygiene, recurring ops; SOPs, policy checks, deadlines, escalation rules.
7. **Incident and recovery harness** — outages, regressions, security events, broken workflows; severity, timeline, diagnosis, rollback, mitigation, postmortem.
8. **Science and experiment harness** — literature review, experiment planning, dataset validation, analysis pipelines, reporting; reproducibility artifacts, provenance, uncertainty statements, experiment-state tracking.
9. **Complex project & company operations harness** — long-running programs (company ops, client delivery, OSS maintenance, internal ops, research programs); workstreams, recurring operations, KPI tracking, decision queues, anomaly detection, lifecycle pipelines, budgets, escalation.

## Every specialized harness must define

trigger conditions · fixed vs dynamic phases · required inputs · clarifying questions if needed · workspace/virtual file-system layout · structured intermediate schemas · validation checks per phase · final outputs and templates · approval gates · retry and fallback logic · stop conditions · memory updates · evals for that harness.

> A specialized harness is a **state machine** (see [[02-reliability-math.md]] #4): explicit phases, tracked state, entry/exit criteria, artifacts per stage, resumable mid-run.

## Capability acquisition ladder

The most capable system is **not** built by automating everything at maximum autonomy on day one. It is built by climbing a ladder:

1. **Solve once.** Complete the task at least once, with human support if needed.
2. **Make it repeatable.** Capture the successful trajectory in memory, files, or a runbook.
3. **Turn it into a skill.** Distill SOP + domain knowledge + trigger conditions into a reusable skill/profile supplement.
4. **Turn repeated high-value work into a workflow.** Explicit phases, typed I/O, state tracking, checkpoints.
5. **Turn reliability-critical workflows into specialized harnesses.** Deterministic rails, validation gates, templates, structured artifacts, programmatic final outputs.
6. **Add eval coverage.** Offline tests, scenario tests, production-derived checks. → [[09-evals-and-learning.md]]
7. **Add automation.** Code + AI where needed, triggers/schedules, validation, approvals, artifacts, monitoring.
8. **Add monitoring and interventions.** Watch for drift, failures, stalled work, cost spikes, stale assumptions.
9. **Add trust-based autonomy.** More autonomy only after success is measured in production-like conditions. → [[specs/approval-trust-spec.md]]
10. **Package the gain.** Convert the pattern into a reusable asset: skill · workflow · harness · template · dashboard · eval · policy.

The system becomes "most capable" not when it improvises one impressive run, but when it **repeatedly absorbs new domains through this ladder**.

## Universal computer-work surface

The system should eventually expose or emulate a concrete surface for general computer work, not just "agentic reasoning":

terminal/shell execution · git & repository operations · local/remote file management · browser automation (persistent sessions, auth reuse, evidence capture) · desktop automation for native apps · screenshots/vision/coordinate fallback for arbitrary UI · document/deck/report generation · spreadsheet modeling · database exploration/query/migration/admin · cloud CLI & console ops · email/chat/calendar/meeting workflows · CRM/ERP/support/finance/ticketing · design & asset workflows · research/browsing/citation/source validation · schedulers/monitors/incidents/recurring automations.

If the runtime doesn't natively expose a surface: **add an adapter · scaffold the missing layer · or explicitly narrow the current milestone.** Tool/capability mapping → [[specs/tool-selection-spec.md]].
