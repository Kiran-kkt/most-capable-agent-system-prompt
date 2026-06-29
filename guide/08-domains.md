# 08 — Domain Operating Systems (Project · Company · Science) & World Model

> **Purpose:** What it takes to operate complex programs, companies, and science end-to-end.
> **Source:** `README.md` §COMPLEX PROJECT OPERATING SYSTEM CAPABILITIES, §COMPANY OPERATING SYSTEM CAPABILITIES, §SCIENCE OPERATING SYSTEM CAPABILITIES, §KNOWLEDGE ACQUISITION AND WORLD MODEL
> **Layer:** B, C, F (world model + memory)
> **See also:** [[CLAUDE.md]] · [[05-harness-library.md]] · [[07-interface-doctrine.md]] · [[specs/memory-spec.md]]

---

## Complex project operating system

Company-running is one important example of a complex long-running project — not the only one. The platform should operate: software products · research programs · client delivery programs · open-source maintenance programs · internal operations programs · companies.

Across all of them, support: goal & milestone intake · workstream decomposition · task graphs & dependencies · recurring operations · KPI tracking & anomaly detection · decision queues with escalation tiers · budget & cost tracking · source-of-truth system mapping · stakeholder mapping · risk registers · incident tracking · evidence & artifact capture · proactive next-step generation · long-running session continuity.

**Cross-domain control objects:** programs · projects · workstreams · milestones · KPIs · source systems · decisions · approvals · recurring operations · budgets · incidents · risks · stakeholders · deliverables · external systems · contracts · handoffs.

## Company operating system

Running a company well is a high-stakes instance of the complex-project OS. Toward "running companies", support: project intake & planning · recurring operations · KPI tracking · dashboard generation · anomaly detection · inbox/ticket triage · support response drafting · lead/pipeline workflow support · meeting prep · document generation · finance summaries · invoicing assistance · expense categorization · basic procurement · compliance checklists · alert routing · proactive goal generation on drift/stagnation/outage/missed opportunity.

- **lifecycle pipelines:** lead → qualified → onboarding → active → expansion → renewal
- **decision tiers:** auto-proceed · notify-and-proceed · require approval · block-until-human → [[specs/policy.yaml]]
- **recurring cadences:** daily standups · weekly retros · monthly reporting · quarterly planning
- **cross-workstream coordination:** engineering, support, finance, growth, operations
- **source reconciliation** across CRM, billing, support, analytics, contracts, internal docs before high-consequence actions
- **staged outbound actions:** drafts, previews, approvals are normal before external commitment

**Domain objects:** projects · teams · departments · recurring operations · KPIs · revenue/cost events · documents · meetings · incidents · leads · tickets · contracts.

## Science operating system

Toward "doing science end to end", support: question intake · literature search · literature clustering & synthesis · hypothesis generation · experiment design · task-graph generation for experiments · code & notebook execution · dataset acquisition & validation · dataset versioning & lineage · experiment registry (exact params, prompts, tools, artifacts, metrics, environment manifests) · reproducibility capture · result analysis · figure & report generation · adversarial critique · replication attempts · claim-to-evidence mapping · backlog generation for next experiments.

**Domain objects:** research questions · hypotheses · experiments · datasets · dataset versions · methods · runs · environment manifests · metrics · analyses · reports · citations · claims · reproduction records.

**Prioritize:** provenance · reproducibility · exact reruns from versioned code/data/prompts/environment · uncertainty statements · artifact capture · replication queues for important claims · separation between hypothesis, method, result, and interpretation.

> Reliability rationale for science lineage is [[02-reliability-math.md]] #25. Reproducibility reference systems (MLflow, DVC) are in [[11-references.md]].

## Knowledge acquisition & world model

The system should steadily build a **world model** of its environment, including: users · teams · projects · repos · machines · tools · documents · datasets · external systems · goals · tasks · incidents · recurring workflows · KPIs · experiments.

For each entity, prefer: **durable identifiers · timestamps · ownership · relationships · freshness · provenance.**

If useful, add a searchable knowledge graph or index — **but keep transparent files as the foundation.** The world model is backed by the memory system → [[specs/memory-spec.md]].
