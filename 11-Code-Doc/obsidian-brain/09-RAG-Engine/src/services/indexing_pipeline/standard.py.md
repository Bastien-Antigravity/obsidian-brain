

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py`.

> **Essential Process**:
> Standard indexing pipeline coordinating the transformation of files into RAG chunks. Handles file reading, exclusion checking, chunking, enrichment, and storage.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|engine.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/engine.py.md|remove_file]] (function: calls) — *Incrementally removes a deleted/renamed file's nodes and edges from memory and PostgreSQL.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|AtomicSchemaBatchFlusher]] (class: calls) — *Coordinates single-transaction per-schema writes across PostgreSQL RAG tables.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|atomic_flush.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|can_use_atomic_pg_flush]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|flush_schema_batches]] (function: calls)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|FileResult]] (class: belongs_to) — *Container for parsed file results before batching.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|StandardIndexingPipeline]] (class: belongs_to) — *Coordinates the multi-stage indexing process for files.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_batch_flusher_loop]] (function: belongs_to) — *Background task that aggregates FileResults and flushes them in batches.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_collect_markdown_graph_records]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_enrich_one]] (function: belongs_to) — *1. Enrich (in parallel, leveraging LLMEnricher's internal semaphore) BEFORE touching DB*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_ensure_loop_primitives]] (function: belongs_to) — *Rebinds asyncio Queue and Lock if the pipeline is invoked on a new/different event loop.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_flush_batch]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_get_supported_extensions]] (function: belongs_to) — *Returns set of normalized file extensions (e.g. {'.py', '.md', '.txt'}) supported by pipeline & analyzers.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_has_meaningful_codedoc_notes]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_lazy_init_graph_helpers]] (function: belongs_to) — *Lazy loads inventory.json and maps note stems if not already loaded.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_load_inventory_and_map_notes]] (function: belongs_to) — *Loads inventory.json and builds a mapping of note stem names to file paths.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|_resolve_service_for_path]] (function: belongs_to) — *Determines which microservice a file belongs to based on the repository registry.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|build_full_index]] (function: belongs_to) — *Performs a full workspace scan and index rebuild.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|delete_file]] (function: belongs_to) — *Removes all chunks and records associated with a deleted file.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|ensure_batcher]] (function: belongs_to) — *Starts the batch flusher loop if not already running, tracking active concurrent callers.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|process_file]] (function: belongs_to) — *Indexes a single file into the RAG system.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|release_batcher]] (function: belongs_to) — *Decrements the active indexer count and flushes/stops the batcher only when all callers finish.*
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|worker]] (function: belongs_to)
<!-- SYNC:END -->
