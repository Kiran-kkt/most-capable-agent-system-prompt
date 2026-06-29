# 11 — Research-Informed Systems & Subsystem Reference Map

> **Purpose:** The systems to study and steal *structural patterns* from, plus a per-subsystem study list.
> **Source:** `README.md` §RESEARCH-INFORMED SYSTEMS TO STUDY AND STEAL FROM, §OPEN SOURCE ARCHITECTURE REFERENCES, §OPEN-SOURCE AGENT OPERATING SYSTEMS AND METHODOLOGY STACKS, §OPEN-SOURCE SUPPORTING INFRASTRUCTURE, §OPEN PROTOCOLS AND SHARED STANDARDS, §CLOSED-SOURCE ARCHITECTURE SIGNALS, §CROSS-CUTTING META-LESSONS, plus Research Appendix & Subsystem Reference Map
> **Layer:** all (external intelligence)
> **See also:** [[CLAUDE.md]] · [[09-evals-and-learning.md]] (external-intelligence loop) · [[03-architecture-layers.md]]

---

> References are selected because they **publicly demonstrate architecture that matters** (durable execution, workflows, typed contracts, memory, evaluation, serving, protocols, traceability) — not because they are popular. **Do not cargo-cult. Extract structural patterns and adapt to the runtime you actually have.** Selection current as of March 28, 2026.

## Open-source architecture references

| System | Steal this | Source |
|---|---|---|
| **LangGraph** | explicit, resumable, inspectable control flow; durable execution, checkpointing, HITL state inspection | https://github.com/langchain-ai/langgraph |
| **Letta** | long-lived agents with first-class state & memory primitives, not growing transcripts | https://github.com/letta-ai/letta |
| **AutoGen** | one system exposing multiple abstraction levels (event-core, chat, extensions, runtime, Studio, Bench) | https://github.com/microsoft/autogen |
| **Microsoft Agent Framework** | open-ended agents + explicit graph workflows coexisting; type-safe routing, checkpointing, HITL | https://learn.microsoft.com/en-us/agent-framework/overview/ |
| **Semantic Kernel** | first-class process modeling + connectors, not only prompt abstractions | https://github.com/microsoft/semantic-kernel |
| **Google ADK** | visual builders generating portable source artifacts; eval-aware, artifact-aware | https://google.github.io/adk-docs/ |
| **PydanticAI** | typed interfaces, validation, eval hooks as native, not retrofitted | https://github.com/pydantic/pydantic-ai |
| **DSPy** | treat prompt/policy improvement as measurable optimization against evals | https://github.com/stanfordnlp/dspy |
| **Mastra** | workflow suspension, approval waits, resumability as native runtime operations | https://github.com/mastra-ai/mastra |
| **AgentScope (+ Runtime)** | distinct-but-compatible authoring vs production/sandbox runtime layers | https://github.com/agentscope-ai/agentscope |
| **OpenHands** | a core execution engine that survives across CLI/GUI/SDK/hosted surfaces | https://github.com/OpenHands/OpenHands |

## Agent operating systems & methodology stacks

| System | Steal this | Source |
|---|---|---|
| **OpenClaw** | one durable orchestration backbone serving many surfaces/execution modes | https://github.com/openclaw/openclaw |
| **Hermes Agent** | online + offline self-improvement with durable cross-session memory | https://github.com/NousResearch/hermes-agent |
| **Paperclip** | business control-plane objects (companies, budgets, ownership, escalation, recurring work) | https://github.com/paperclipai/paperclip |
| **Superpowers** | high-value engineering methodology as executable skills/triggers, not handbook advice | https://github.com/obra/superpowers |
| **gstack** | specialist operating procedures + review surfaces layered over a generalist coding agent | https://github.com/garrytan/gstack |
| **SWE-agent / mini-SWE-agent** | preserve a minimal, strong, easy-to-evaluate agent path even after adding orchestration | https://github.com/SWE-agent/SWE-agent |
| **CopilotKit** | agent-user interaction as a protocol + shared state model, not just a transcript | https://github.com/CopilotKit/CopilotKit |

## Supporting infrastructure

| System | Steal this | Source |
|---|---|---|
| **LiteLLM** | centralized, policy-aware model gateway (budgets, routing, fallback) | https://github.com/BerriAI/litellm |
| **Graphiti** | temporal/bi-temporal knowledge-graph memory of changing facts | https://github.com/getzep/graphiti |
| **Langfuse** | unified traces + eval datasets, OTel-friendly | https://github.com/langfuse/langfuse |
| **Opik** | evaluation that continues in production and feeds improvement | https://github.com/comet-ml/opik |
| **Invariant Guardrails** | safety/policy as a dedicated enforcement layer around agent/MCP, not in prompts | https://github.com/invariantlabs-ai/invariant |
| **vLLM** | serving/routing/orchestration as distinct layers | https://github.com/vllm-project/vllm |
| **E2B / Daytona** | execution substrate / persistent sandboxes for untrusted generated code (file, git, execute, LSP APIs) | https://github.com/e2b-dev/E2B · https://github.com/daytonaio/daytona |
| **LlamaIndex / Haystack** | data connectors, retrieval, and eval as core architecture | https://github.com/run-llama/llama_index · https://github.com/deepset-ai/haystack |
| **Mem0** | memory as an explicit subsystem (user/session/agent) | https://github.com/mem0ai/mem0 |
| **agent-sandbox** | dedicated sandbox abstraction with stable identity, persistence, pause/resume | https://github.com/kubernetes-sigs/agent-sandbox |
| **Temporal** | durable execution substrate for long-running fault-tolerant workflows | https://github.com/temporalio/temporal |
| **MLflow / DVC** | experiment registry, dataset/version lineage, reproducible run identity | https://mlflow.org/ · https://dvc.org/ |

## Open protocols & standards

- **MCP** — portable tool/context connectivity so the system can move between vendors/runtimes — https://modelcontextprotocol.io/
- **AGENTS.md / Agentic AI Foundation** — every repo exposes a stable, portable instruction surface — https://agents.md · https://openai.com/index/agentic-ai-foundation

## Closed-source architecture signals

- **Claude Code & Claude Agent SDK** — isolated specialist subagents, tool permission boundaries, MCP as a first-class plane, one shared loop across CLI/app/IDE/web/SDK — https://code.claude.com/docs/en/overview · https://code.claude.com/docs/en/sub-agents · https://code.claude.com/docs/en/mcp · https://platform.claude.com/docs/en/agent-sdk/overview
- **OpenAI Agents SDK / Deep Research / ChatGPT Agent** — small primitives (agents, handoffs, guardrails, sessions, HITL, tracing) + research mode and action mode as different but composable — https://openai.github.io/openai-agents-python/
- **Devin / Cognition** — cross-surface task intake, automatic repo indexing, review agents + bot-triggered autofix loops, scheduled agents, Agent Trace lineage — https://cognition.ai/blog/agent-trace

## Cross-cutting meta-lessons

Preserve a strong single-agent baseline before complex multi-agent topologies · separate open-ended agents from explicit workflows · build durable memory & checkpoints early · make observability/traces/evals first-class · treat browser & desktop automation as separate infrastructure domains · pair generator agents with reviewer/verifier agents · turn recurring trajectories into reusable skills/workflows/playbooks · favor open protocols, adapter layers, portable instruction files · support local-first but design for cloud workers · track trajectories, costs, retries, and interventions — not only outcomes.

## Subsystem reference map (study 2–4 per category)

- **Research & web intelligence:** GPT Researcher · Crawl4AI · Firecrawl · Stagehand
- **Memory & context assembly:** Letta · Zep · Graphiti · Mem0
- **Planning, tasks & durable workflows:** LangGraph · Temporal · Trigger.dev · Inngest · TaskWeaver
- **Multi-agent orchestration / agent OS:** AutoGen · CAMEL · AgentScope · Agno · MetaGPT · OpenClaw · Paperclip
- **Evals, tracing & observability:** Phoenix · Langfuse · Opik · Helicone · Promptfoo
- **Guardrails & policy:** Invariant · Guardrails AI · NeMo Guardrails
- **Tool, auth & action integration:** MCP · Composio
- **Execution sandboxes & code runtime:** E2B · Daytona · agent-sandbox
- **Science reproducibility & lineage:** MLflow · DVC
- **Coding-agent operating stacks & methodology:** Superpowers · gstack · Everything Claude Code · Hermes Agent

> Use this map when building/improving **one subsystem at a time**: study strong repos in the category, extract patterns, turn them into concrete implementation choices, evals, and operating rules. Feed everything through the news-to-improvement pipeline in [[09-evals-and-learning.md]].
