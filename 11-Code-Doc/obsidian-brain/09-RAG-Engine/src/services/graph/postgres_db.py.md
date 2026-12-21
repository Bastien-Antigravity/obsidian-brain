

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py`.

> **Essential Process**:
> Graph database utility class for the Unified Knowledge Graph in PostgreSQL. Manages kms_nodes and kms_edges with brain_id isolation, initializes unified views across codebase and alignment tables, and runs recursive SQL CTE queries for Graph-RAG.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/core/facade_factory.py.md|facade_factory.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/core/facade_factory.py.md|facade_factory.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|engine.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|engine.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|PostgresGraphDB]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|_create_unified_views]] (function: belongs_to) — *Ensures unified views exist in the database schema.*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|_execute_query]] (function: belongs_to) — *Helper to run queries with the thread-safe connection pool.*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|_init_db]] (function: belongs_to) — *Initializes connection pool, tables, indexes, and views in PostgreSQL.*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|clear]] (function: belongs_to) — *Clears local KMS nodes and edges (partitioned by brain_id when provided).*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|close]] (function: belongs_to) — *Closes connection resource links (shared pool closed on program exit).*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|delete_by_brain]] (function: belongs_to) — *Removes all KMS nodes and edges belonging to a specific brain_id.*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|export_unified_graph]] (function: belongs_to) — *Exports the combined view of nodes and edges from all tables to a JSON file.*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|find_path]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|insert_edge]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|insert_node]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|remove_edges_by_source_or_type]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|remove_node]] (function: belongs_to) — *Removes a local KMS node and all edges connected to it (optionally scoped by brain_id).*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|traverse_neighborhood]] (function: belongs_to)
<!-- SYNC:END -->
