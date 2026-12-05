

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py`.

> **Essential Process**:
> Unified orchestrator for indexing and hybrid querying in the RAG Engine. Acts as the central point of contact for external consumers (CLI, MCP, Web).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|constants.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|is_path_excluded]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/core/workspace_registry.py.md|get_workspace_registry]] (function: calls) — *Returns the process-wide WorkspaceRegistry singleton.*
- [[obsidian-brain/09-RAG-Engine/src/core/workspace_registry.py.md|resolve_brain_for_path]] (function: calls) — *Resolves the owning brain_id for an absolute filesystem path via deepest prefix match.*
- [[obsidian-brain/09-RAG-Engine/src/core/workspace_registry.py.md|resolve_workspace_root]] (function: calls) — *Resolves the workspace root directory for the given brain_id (defaults to primary).*
- [[obsidian-brain/09-RAG-Engine/src/core/workspace_registry.py.md|workspace_registry.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|add_documents]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|check_alignment]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|clear]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|get_all]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|get_linked_docs]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|get_parent]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|multi_tenant_proxy.py]] (same_package)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|reset_registry]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|reset_store]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/multi_tenant_proxy.py.md|store_parents_batch]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/alignment.py.md|alignment.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/enricher.py.md|enrich_pending]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/enricher.py.md|enricher.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/enricher.py.md|start_background_loop]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/enricher.py.md|stop_background_loop]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/indexing_pipeline.py.md|build_full_index]] (function: calls) — *Scans the entire workspace and performs a comprehensive re-index.*
- [[obsidian-brain/09-RAG-Engine/src/interfaces/indexing_pipeline.py.md|indexing_pipeline.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/indexing_pipeline.py.md|process_file]] (function: calls) — *Processes and indexes a single file based on its path.*
- [[obsidian-brain/09-RAG-Engine/src/interfaces/parent_store.py.md|parent_store.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/query_engine.py.md|query_engine.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/query_expander.py.md|expand_query]] (function: calls) — *Expands a given query into multiple semantic variants.*
- [[obsidian-brain/09-RAG-Engine/src/interfaces/query_expander.py.md|query_expander.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/vector_store.py.md|vector_store.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/watcher.py.md|start]] (function: calls) — *Starts the background file watch loop.*
- [[obsidian-brain/09-RAG-Engine/src/interfaces/watcher.py.md|stop]] (function: calls) — *Stops the background file watch loop.*
- [[obsidian-brain/09-RAG-Engine/src/interfaces/watcher.py.md|watcher.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/models/metadata.py.md|MChunkMetadata]] (class: calls) — *Normalized metadata for a logical chunk.*
- [[obsidian-brain/09-RAG-Engine/src/models/metadata.py.md|metadata.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/models/request.py.md|MQueryRequest]] (class: calls) — *Encapsulates search parameters.*
- [[obsidian-brain/09-RAG-Engine/src/models/request.py.md|request.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/models/result.py.md|result.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/markdown_analyzer.py.md|MarkdownAnalyzer]] (class: calls) — *Hierarchical header-based chunker for Markdown.*
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/markdown_analyzer.py.md|analyze]] (function: calls) — *Analyzes markdown files and splits them into logical chunks by headers.*
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/markdown_analyzer.py.md|markdown_analyzer.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/config/db_config.py.md|get]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/config/db_config.py.md|set]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/enricher/llm_enricher.py.md|load_pending_from_store]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/enricher/llm_enricher.py.md|set_stores]] (function: calls) — *Late-bind stores (called by the facade factory after construction).*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_batch_flusher_loop]] (function: calls) — *Background task that aggregates FileResults and flushes them in batches.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_load_inventory_and_map_notes]] (function: calls) — *Loads inventory.json and builds a mapping of note stem names to file paths.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|ensure_batcher]] (function: calls) — *Starts the batch flusher loop if not already running, tracking active concurrent callers.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|release_batcher]] (function: calls) — *Decrements the active indexer count and flushes/stops the batcher only when all callers finish.*
- [[obsidian-brain/09-RAG-Engine/src/services/seed/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/seed/seed_service.py.md|SeedService]] (class: calls) — *Manages exporting and importing sanitized seed data for the RAG Engine.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/main.py.md|main.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (same_package)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|RAGFacade]] (class: belongs_to) — *Main entry point and orchestrator for the RAG engine.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|_build_index_unlocked]] (function: belongs_to) — *Internal full-index builder executed while watcher is already paused.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|_hydrate_chunk]] (function: belongs_to) — *Internal helper for concurrent hydration.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|_index_directory_unlocked]] (function: belongs_to) — *Internal directory indexing helper executed while watcher is paused.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|_index_workspace_unlocked]] (function: belongs_to) — *Internal workspace indexing helper executed while watcher is paused.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|_reset_index_unlocked]] (function: belongs_to) — *Internal storage reset helper executed while watcher is paused.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|_sem_process]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|_should_sync_code_mirror]] (function: belongs_to) — *Returns True only for source code files outside 11-Code-Doc mirror directories.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|_toggle_indexing_mode]] (function: belongs_to) — *Serializes bulk re-indexing and toggles WATCHER -> INDEXING -> WATCHER automatically.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|analyzer]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|build_index]] (function: belongs_to) — *Builds full index asynchronously (toggles Watcher -> Indexing -> Watcher).*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|delete_by_brain]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|delete_file]] (function: belongs_to) — *Orchestrates real-time removal of deleted file records asynchronously.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|enrich_now]] (function: belongs_to) — *Triggers an immediate enrichment pass on all pending chunks.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|enrich_pending_records]] (function: belongs_to) — *Standalone run to enrich pending/unenriched records loaded from database.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|export_seed]] (function: belongs_to) — *Exports database tables in schema to a sanitized seed package.*
<<<<<<< HEAD
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|get_brain_stats]] (function: belongs_to) — *Calculates metadata stats via lightweight SQL summary while respecting squad firewalls.*
=======
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|get_brain_stats]] (function: belongs_to) — *Calculates metadata stats while respecting squad firewalls.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|get_runtime_mode]] (function: belongs_to) — *Returns active RAG runtime mode ('indexing', 'watching', or 'paused').*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|get_web_root]] (function: belongs_to) — *Returns path to the dashboard static files.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|import_seed]] (function: belongs_to) — *Imports seed datasets from JSONL.gz into PostgreSQL schema.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|index_directory]] (function: belongs_to) — *Walks and indexes a specific directory or microservice repository path.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|index_document_content]] (function: belongs_to) — *Ingests and embeds a document directly into the specified brain partition.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|index_file]] (function: belongs_to) — *Orchestrates file processing asynchronously.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|index_workspace]] (function: belongs_to) — *Walks and indexes all supported files in a registered domain workspace.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|is_database_empty]] (function: belongs_to) — *Checks whether database has 0 indexed records.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|is_watcher_active]] (function: belongs_to) — *Returns True when the background file watcher is running and not paused.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|lexical_store]] (function: belongs_to) — *Provides direct access to lexical store (delegates to query_engine or pipeline).*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|pause_watcher]] (function: belongs_to) — *Pauses background file watching (e.g. before external/dashboard re-indexing).*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|query]] (function: belongs_to) — *Hybrid search with context hydration asynchronously.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|reset_and_build_index]] (function: belongs_to) — *Atomically resets all storage layers and rebuilds full index under one watcher toggle.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|reset_index]] (function: belongs_to) — *Resets all storage layers for a clean rebuild (toggles Watcher -> Indexing -> Watcher).*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|resume_watcher]] (function: belongs_to) — *Resumes background file watching as the default steady-state mode.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|sem_process]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|start_enricher_loop]] (function: belongs_to) — *Starts the background LLM enrichment loop. Safe to call at server start.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|start_watcher]] (function: belongs_to) — *Starts background file monitoring.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|stop_enricher_loop]] (function: belongs_to) — *Stops the background LLM enrichment loop gracefully.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|stop_watcher]] (function: belongs_to) — *Stops background file monitoring.*
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|sync_docs]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|workspaces_root]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/rest/rest_handler.py.md|rest_handler.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/mcp/tools.py.md|tools.py]] (calls)
<!-- SYNC:END -->
