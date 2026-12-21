

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py`.

> **Essential Process**:
> Core analysis engine for the Codebase Visualizer. Orchestrates file scanning, multi-language parsing, symbol resolution, and graph data export.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|PostgresCodebaseDB]] (class: calls) — *Manages a PostgreSQL database containing the codebase static analysis graph data.*
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|clear]] (function: calls) — *Deletes codebase nodes and edges scoped to a specific brain_id (never truncates all brains).*
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|delete_by_file]] (function: calls) — *Atomically removes all codebase nodes and incident edges associated with a single file.*
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|get_edges]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|get_nodes]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|insert_edge]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|insert_edges_batch]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|insert_node]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|insert_nodes_batch]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|postgres_db.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|postgres_db.py]] (same_package)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|replace_file_graph]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|PostgresGraphDB]] (class: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|export_unified_graph]] (function: calls) — *Exports the combined view of nodes and edges from all tables to a JSON file.*
- [[obsidian-brain/09-RAG-Engine/src/services/graph/postgres_db.py.md|postgres_db.py]] (imports)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|CodebaseAnalyzer]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|_FileStagingCollector]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|_evict_file_memory]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|_export_results]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|_index_file_node]] (function: belongs_to) — *Registers a file node in fast path, directory, and basename lookup maps.*
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|_register_go_module]] (function: belongs_to) — *Parses a go.mod module directive and maps module path -> workspace-relative directory.*
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|_scan_workspaces]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|add_edge]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|add_node]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|index_single_file]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|register_symbol]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|remove_file]] (function: belongs_to) — *Incrementally removes a deleted/renamed file's nodes and edges from memory and PostgreSQL.*
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|resolve_symbol_reference]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|run_analysis]] (function: belongs_to) — *Main entry point for analysis.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|standard.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|standard.py]] (imports)
<!-- SYNC:END -->
