---
source: obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:37.757577
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: orchestrator.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py`.

> **Essential Process**:
> Orchestrator agent daemon responsible for decomposing user goals, delegating tasks to specific agents, and preserving cross-brain task_context across @developer and @qa handoffs.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/eval_agent.py.md|publish]] (function: calls) — *Records outgoing agent payloads published during evaluation.*
- [[obsidian-brain/08-Squad-Agent/src/lib/task_decomposer.py.md|TaskDecomposer]] (class: calls)
- [[obsidian-brain/08-Squad-Agent/src/lib/task_decomposer.py.md|format_execution_plan]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/lib/task_decomposer.py.md|task_decomposer.py]] (imports)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py.md|OrchestratorAgent]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py.md|_compile_active_instruction]] (function: belongs_to) — *Extends active system instruction with explicit cross-brain delegation directives.*
- [[obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py.md|_query_code_graph_inbound_count]] (function: belongs_to) — *Queries PostgreSQL 09-RAG-Engine codebase graph for distinct inbound consumers of a file.*
- [[obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py.md|_record_strategic_milestone_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py.md|db_insert]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py.md|evaluate_and_split_task]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/orchestrator.py.md|execute_tool]] (function: belongs_to) — *Dynamic tool execution handler for Orchestrator.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
