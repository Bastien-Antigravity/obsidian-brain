

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py`.

> **Essential Process**:
> Lexical search store implementation using PostgreSQL Full Text Search (FTS). Provides keyword-based retrieval with Postgres persistence for the RAG engine.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|_execute_query]] (function: calls) — *Helper to run queries with the thread-safe connection pool.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|_init_db]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|HAS_POSTGRES]] (constant: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|assert_schema_allowed_in_database]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|get_pg_pool]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|get_schema_name]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|pg_pool.py]] (imports)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|HAS_POSTGRES]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|PostgresLexicalStore]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_CAMEL_SPLIT_1]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_CAMEL_SPLIT_2]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_LEXICAL_SPLIT_PATTERN]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_add_token]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_delete]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_execute_query]] (function: belongs_to) — *Helper to run queries with the thread-safe connection pool.*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_init_db]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_read]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_reindex]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_reset]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_update]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|_write]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|add_documents]] (function: belongs_to) — *Adds or updates lexical entries in Postgres with weighted contextual FTS (Upsert).*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|close]] (function: belongs_to) — *Closes connection resource links (shared pool closed on program exit).*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|delete_by_brain]] (function: belongs_to) — *Removes all lexical entries belonging to a specific brain partition.*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|delete_by_source]] (function: belongs_to) — *Removes all lexical entries belonging to a specific source file.*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|query]] (function: belongs_to) — *Performs a code-aware English lexical search query using Postgres Full Text Search (FTS).*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|reindex_chunk]] (function: belongs_to) — *Updates JSONB metadata and recomputes weighted English tsvector in-place.*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|reset_store]] (function: belongs_to) — *Deletes all documents from the store.*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|set_bulk_mode]] (function: belongs_to) — *Enables or disables bulk ingestion mode.*
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|tokenize_english_code_query]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|update_metadata]] (function: belongs_to) — *Merges metadata updates into existing JSONB metadata for a chunk.*
<!-- SYNC:END -->
