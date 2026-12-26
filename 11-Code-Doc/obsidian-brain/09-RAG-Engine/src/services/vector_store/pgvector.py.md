

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py`.

> **Essential Process**:
> Vector store implementation using pgvector in PostgreSQL for semantic search. Handles document embedding, upserting, and cosine distance queries.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|assert_schema_allowed_in_database]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|get_pg_pool]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|get_schema_name]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|pg_pool.py]] (imports)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|HAS_DEPENDENCIES]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|PgVectorStore]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_backfill]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_delete]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_execute_query]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_fetch_existing]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_init_db]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_persist]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_read]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_reset]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_update]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|_write]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|add_documents]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|backfill_missing_zones]] (function: belongs_to) — *Backfills canonical zone labels on legacy 'Unzoned' rows across embeddings and lexical_entries.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|close]] (function: belongs_to) — *Closes connection resource links (shared pool closed on program exit).*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|delete_by_brain]] (function: belongs_to) — *Deletes all embeddings for a specific brain_id, cleanly unmerging it from the knowledge graph.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|delete_by_source]] (function: belongs_to) — *Removes all vectors belonging to a specific source file.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|encode_documents]] (function: belongs_to) — *Encodes document texts in batches before opening database write transactions.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|encode_queries]] (function: belongs_to) — *Encodes query texts once into float vectors for reuse across multiple schemas.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|get_all]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|get_all_ids]] (function: belongs_to) — *Retrieves all vector entry IDs without fetching document text or metadata blobs.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|get_all_source_paths]] (function: belongs_to) — *Retrieves distinct source file paths stored in the vector collection.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|get_metadata_summary]] (function: belongs_to) — *Aggregates (source_path, zone, chunk_count) directly in SQL without loading document blobs.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|model]] (function: belongs_to) — *Lazily loads and caches the shared BGE-M3 SentenceTransformer model instance.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|query]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|reembed_chunk]] (function: belongs_to) — *Merges enrichment metadata, recomputes contextual BGE-M3 embedding, and updates pgvector in-place.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|reset_store]] (function: belongs_to) — *Deletes and re-initializes the entire database.*
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|update_metadata]] (function: belongs_to) — *Merges metadata updates into existing JSONB metadata for a chunk.*
<!-- SYNC:END -->
