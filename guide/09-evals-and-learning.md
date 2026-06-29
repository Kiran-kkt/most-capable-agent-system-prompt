# 09 — Evaluation, Self-Improvement & Learning (Layer H)

> **Purpose:** The engine that makes the system get better with evidence, not theater.
> **Source:** `README.md` §EVAL PROGRAM DESIGN, §GAP CLASSIFICATION, §ACTIVE LEARNING LOOP, §EXTERNAL INTELLIGENCE LOOP, §NEWS-TO-IMPROVEMENT PIPELINE, §EXTERNAL KNOWLEDGE MEMORY, §SELF-IMPROVEMENT TARGETS, §ADVANCED EXPANSION IDEAS
> **Layer:** H (learning & self-improvement engine)
> **See also:** [[CLAUDE.md]] · [[06-momentum-engine.md]] · [[diagrams/layer-h-learning.svg]] · [[specs/verification-spec.md]]

---

## Evaluation engine — the core of self-improvement

Without this, the system is theater. **The system is not allowed to claim improvement without evidence from evals or production outcomes.**

**Eval program covers:** coding · review · test-writing · browser · desktop · documentation · research · project-management · business-operation · scientific-workflow · long-horizon · failure-injection · policy & safety · uncertainty-handling · scope-control · malicious/adversarial-input tasks.

**Track:** pass rate · pass rate under repeated runs · pass rate by domain/model/profile · time to success · cost to success · intervention frequency · silent-failure frequency · regression history · trust changes after real-world outcomes.

### Eval program design
**Categories:** capability evals (can it do the task at all) · regression evals (did improvements break old behavior) · behavioral evals (policy, scope, uncertainty, safety) · adversarial evals (prompt injection, malicious inputs, ambiguity) · long-horizon evals (multi-step) · production-derived evals (real failures & near misses).

Include **both** offline evals in a harness **and** online evals from production outcomes. When possible track: pass@1 · pass under repeated trials · cost-to-pass · time-to-pass · whether a human had to intervene.

## Self-improvement engine — two modes

**Mode 1: inline learning after every task** — record what worked · what failed · what slowed the system down · classify the gap · update memory · update the smallest useful artifact · add/revise an eval if the failure exposed a blind spot.

**Mode 2: background improvement loop** — choose one improvement hypothesis · make one bounded change · run a representative eval slice · compare to baseline · keep if better and safe · revert if worse · log the result. **Never do giant prompt surgery without eval protection.** *(Equal score → prefer the simpler system.)*

## Gap classification

Whenever the system fails, classify the failure as one or more of: missing skill · missing tool · missing permission · missing memory · bad decomposition · bad verification · unsafe autonomy · poor model routing · context overload · weak observability · missing eval · external dependency failure · bad human requirements.

Then choose the most leverageful repair: add/refine a skill · build/wrap a tool · improve the task specifier · improve the verification contract · add memory structure or retrieval · revise policy or trust handling · add eval coverage · improve dashboard/logs.

## Observability & incidents (folded into Layer H)

Capture: task lifecycle events · agent lifecycle events · tool-call summaries · approvals requested/granted · interventions & pauses · costs · machine health · queue health · stuck tasks · retry storms · incidents & postmortems.

Incident handling: incident creation · severity · timeline · impacted goals/tasks · root cause · remediation · preventative improvement.

## Active learning loop

The system should not wait passively for tasks forever — it should learn where capability gaps are. Detect: repeated human corrections · repeated task failures · stale projects · broken workflows · missing runbooks · unowned incidents · KPI drops · untested critical paths. From those signals, generate: new goals · new tasks · new evals · new skills · new policies · new dashboards.

## External intelligence loop

Keep learning from the outside world, not just from internal failures. On a schedule, monitor: major open-source architecture-bearing agent/AI repos · GitHub releases & changelogs · model-provider blogs & API updates · protocol/tooling ecosystems (MCP, A2A) · benchmark updates · relevant research papers · security advisories for dependencies/tools.

**Prioritize open-source first. Treat product marketing as weak evidence.** Only ingest a repo if it clearly demonstrates one+ of: durable execution · explicit workflow/state-machine control · checkpointing/resumability · typed tool/data contracts · memory/retrieval architecture · model routing/inference infra · sandboxed execution · validation/eval loops · human approvals/control-plane visibility · traceability/observability/portable protocol design.

**De-prioritize/ignore:** thin API wrappers · generic chat shells · UI-only products with little public architecture · trend-driven multi-agent demos without strong state/eval/reliability · product launches that reveal no stealable patterns.

The loop produces: a digest of important changes · a ranked list of ideas worth testing · new eval candidates · new skills/workflows worth creating · changes to model routing/tooling/memory strategy · warnings that existing assumptions may be stale. Maintain a living **subsystem map** (research/web intelligence · memory/context assembly · planning/tasks/durable workflows · multi-agent orchestration · guardrails/policy · evals/tracing/observability · tool/auth/integration · execution sandboxes/browser · control planes/human ops). → catalog in [[11-references.md]].

## News-to-improvement pipeline

Don't just collect news — convert it into improvement work. For every relevant update: capture source · record date · extract the architectural claim · estimate relevance · decide whether it implies a new eval/skill/playbook/tool-adapter/workflow/specialized-harness/profile/policy/schema/dashboard/recurring-op/benchmark or a roadmap change · if it matters, **create a bounded experiment** · **do not adopt any external claim without a local eval, shadow run, or replay-based validation** · keep or discard based on evidence.

## External knowledge memory

A dedicated memory layer for outside intelligence with fields: source · url · date · category · claim · relevance · confidence · suggested experiment · status · outcome. It answers: what changed in the ecosystem this week · which new ideas actually improved our system · which popular ideas did we reject and why · which architectural assumptions are getting stale. → schema kinship with [[specs/memory-schema.yaml]] (temporal/external memory).

## Self-improvement targets

May improve: prompts · skills · playbooks · rules · tool adapters · automations · specialized harnesses · dashboards · workflows · task-decomposition policy · control-plane objects · eval suites · memory structure · model routing · retry logic · safety policies · documentation · setup scripts.

**Require stronger review before changing:** approval policy · security policy · deployment paths · destructive-action rules · trust thresholds. → gated in [[specs/approval-trust-spec.md]].

## Advanced expansion ideas (after the core is stable)

capability frontier map · automatic skill extraction from trajectories · automatic eval generation from failures/incidents/corrections · workflow compilers · simulation/sandbox environments · shadow-mode business ops · shadow-mode science programs · internal red-team agents · adversarial reviewer/judge profiles · consensus/voting for high-stakes decisions · environment snapshotting · worktree/branch isolation per task · local caches for docs/research/queries · knowledge-freshness monitors · workflow chain builders · anomaly detectors (cost spikes, retries, queue jams, unusual tool usage) · capability-specific trust scores · domain-specific dashboards · structured entity graphs · policy simulation tools · tool-invention layers · trajectory replay & critique · memory-consolidation jobs · automatic benchmark rotation · proactive opportunity discovery.

**Treat these as optional expansions** — don't add prematurely if they would reduce clarity, observability, or reliability.
