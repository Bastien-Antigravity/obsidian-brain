---
source: obsidian-brain/09-RAG-Engine/src/core/facade_factory.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:56:02.754432
---

# Mirror: facade_factory.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/core/facade_factory.py`.

> **Essential Process**:
> Core singleton factory for assembling the RAGFacade orchestrator and its storage, indexing, query, alignment, and watcher dependencies.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|PostgresGraphDB]] (class: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|postgres_db.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|MultiTenantGraphDBProxy]] (class: calls) — *Routes relational graph schema mappings to schema-specific PostgresGraphDB instances.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/core/facade_factory.py.md|get_rag_facade]] (function: belongs_to) — *Factory to construct and return a singleton RAGFacade instance.*
- [[obsidian-brain/09-RAG-Engine/src/core/facade_factory.py.md|patched_get_language]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/core/facade_factory.py.md|patched_get_parser]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
