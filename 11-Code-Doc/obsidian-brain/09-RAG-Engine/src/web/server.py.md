

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/web/server.py`.

> **Essential Process**:
> Unified FastAPI web server for RAG Dashboard and Codebase Visualizer. Pure static frontend (SPA) approach using index.html and JSON APIs.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/core/runners.py.md|runners.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/core/runners.py.md|runners.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/core/workspace_registry.py.md|workspace_registry.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|InterceptHandler]] (class: belongs_to) — *Custom logging handler that intercepts standard library logs and routes them to our UniLogger.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|SafeQueueWriter]] (class: belongs_to) — *Thread-safe stdout redirector that prevents recursion and strips log prefixes for the UI.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_DOC_LINK_EDGE_TYPES]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_FALLBACK_GRAPH_JSON_PATH]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_STATIC_DIR]] (constant: belongs_to) — *Mount static files at / using absolute path*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_SYMBOL_NODE_TYPES]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_build_runtime_config_payload]] (function: belongs_to) — *Builds authoritative runtime configuration metadata directly from validated AppConfig.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_ensure_graph_json_exported]] (function: belongs_to) — *Auto-hydrates codebase_graph.json from PostgreSQL in fresh Docker/Production containers.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_export_graph_to_writable_path]] (function: belongs_to) — *Exports unified graph JSON to static dir, falling back to .rag_cache on read-only containers.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_get_graph_summary]] (function: belongs_to) — *Computes lightweight node/edge counts from codebase_graph.json cached by file mtime.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_register_mfe_with_web_interface]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_resolve_existing_graph_json_path]] (function: belongs_to) — *Returns the active codebase_graph.json path (static dir or .rag_cache fallback) if present.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_resolve_workspace_source_file]] (function: belongs_to) — *Resolves a validated relative path across WORKSPACE_ROOT, extra Docker workspaces, and /app self-mount.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_setup_uvicorn_logging]] (function: belongs_to) — *Reconfigures Uvicorn logging to use our standardized UniLogger via a Handler.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_strip_prefix]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_toggle_remote_rag_watcher]] (function: belongs_to) — *Notifies the sibling rag-engine REST daemon (:8093) to pause/resume its watcher during dashboard re-indexing.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|_validate_relative_source_path]] (function: belongs_to) — *Validates a relative workspace path against traversal and the global exclusion firewall.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|build_cors_origins]] (function: belongs_to) — *Builds the explicit CORS allowlist from validated AppConfig (zero wildcard origin reflection).*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|catch_all]] (function: belongs_to) — *Fallback route to serve static files.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|emit]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|event_generator]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|flush]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|get_config]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|get_rag_stats]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|index_directory_api]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|open_in_ide]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|rag_search]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|serve_codebase_graph_json]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|serve_source]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|sse_reload_graph]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|start_async_server]] (function: belongs_to) — *Starts the uvicorn server for FastAPI with harmonized logging.*
- [[obsidian-brain/09-RAG-Engine/src/web/server.py.md|write]] (function: belongs_to)
<!-- SYNC:END -->
