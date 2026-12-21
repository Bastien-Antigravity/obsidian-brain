---
source: obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:56:03.304050
---

# Mirror: graph_proxy.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py`.

> **Essential Process**:
> Multi-tenant knowledge graph proxy routing relational node/edge writes and graph traversals across repository-specific PostgreSQL schemas.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/core/facade_factory.py.md|facade_factory.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|MultiTenantGraphDBProxy]] (class: belongs_to) — *Routes relational graph schema mappings to schema-specific PostgresGraphDB instances.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|_create_unified_views]] (function: belongs_to) — *Ensures unified views exist across the database schema.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|_get_active_schemas]] (function: belongs_to) — *Retrieves all active database schemas with 30s TTL caching.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|_get_db]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|_resolve_schema]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|clear]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|close]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|delete_by_brain]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|export_unified_graph]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|find_path]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|insert_edge]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|insert_node]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|remove_edges_by_source_or_type]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|remove_node]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/graph_proxy.py.md|traverse_neighborhood]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
