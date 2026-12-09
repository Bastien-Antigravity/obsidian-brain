

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/query_engine/graph_rag.py`.

> **Essential Process**:
> Graph-RAG Query Engine that extends the Hybrid search engine. Retrieves semantic/lexical hybrid seeds, performs a single batched 1-hop graph neighborhood traversal scoped by brain_id across only the owning schemas, and injects relational context maps into each returned chunk. Boundary failure policy: Fail-Safe graph enrichment (logs WARNING, returns base hybrid results).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/models/chunk.py.md|chunk.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/models/request.py.md|request.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/models/result.py.md|result.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/config/db_config.py.md|get]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/query_engine/hybrid.py.md|HybridQueryEngine]] (class: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/query_engine/hybrid.py.md|hybrid.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/query_engine/hybrid.py.md|hybrid.py]] (same_package)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/query_engine/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/query_engine/graph_rag.py.md|GraphRAGQueryEngine]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/query_engine/graph_rag.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/query_engine/graph_rag.py.md|_format_subgraph_markdown]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/query_engine/graph_rag.py.md|query]] (function: belongs_to) — *Performs hybrid search and enriches results via a single batched graph lookup.*
<!-- SYNC:END -->
