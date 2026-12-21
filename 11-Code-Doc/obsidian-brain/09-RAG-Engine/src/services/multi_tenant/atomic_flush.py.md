---
source: obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-09T17:20:31.775134
---

# Mirror: atomic_flush.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py`.

> **Essential Process**:
> Single-transaction per-schema PostgreSQL batch flusher for StandardIndexingPipeline. Executes stale-row deletion and bulk upserts across embeddings, lexical_entries, parents, kms_nodes, kms_edges, and file_hashes within one ACID PostgreSQL transaction per schema. Boundary failure policy: Rollback + ERROR (re-raises on failure; zero partial commits).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|standard.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/indexing_pipeline/standard.py.md|standard.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|AtomicSchemaBatchFlusher]] (class: belongs_to) — *Coordinates single-transaction per-schema writes across PostgreSQL RAG tables.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|HAS_PSYCOPG2]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|_bucket]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|_commit_single_schema_tx]] (function: belongs_to) — *Executes delete + upsert across all tables in one PostgreSQL transaction.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|_ensure_schema_tables]] (function: belongs_to) — *Ensures target schema tables exist before opening the batch write transaction.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|_is_multi_tenant]] (function: belongs_to) — *Returns True when the vector store routes across per-repository schemas.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|_resolve_default_schema]] (function: belongs_to) — *Resolves the fallback schema name from configured stores or AppConfig.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|_resolve_pool]] (function: belongs_to) — *Resolves the shared PostgreSQL connection pool from bound stores or config.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|can_use_atomic_pg_flush]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py.md|flush_schema_batches]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
