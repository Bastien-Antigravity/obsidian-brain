---
source: obsidian-brain/08-Squad-Agent/src/lib/memory.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:37.760909
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: memory.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/lib/memory.py`.

> **Essential Process**:
> Backward-compatible facade re-exporting all memory store implementations from src.memory.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/memory_store.py.md|MemoryStore]] (class: calls)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|base_agent.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|base_agent.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|controller.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|controller.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/lib/improved_transformer.py.md|improved_transformer.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lib/improved_transformer.py.md|improved_transformer.py]] (same_package)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|DualLayerMemoryStore]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|PostgresMemoryStore]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|RAGMemoryStore]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|ShortTermMemory]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|_buffer]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|_build_rag_query_url]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|_format_results]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|_init_db]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|_normalize_session_id]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|add]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|clear]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|delete_by_brain]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/memory.py.md|retrieve]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lib/orchestration_lib.py.md|orchestration_lib.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lib/orchestration_lib.py.md|orchestration_lib.py]] (same_package)
- [[obsidian-brain/08-Squad-Agent/src/lib/sovereignty.py.md|sovereignty.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lib/sovereignty.py.md|sovereignty.py]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
