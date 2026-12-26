

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py`.

> **Essential Process**:
> Shared PostgreSQL connection pooling and schema name resolver for RAG Engine services. Ensures single-instance connection pooling to prevent DB port exhaustion.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|config.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_db_settings]] (function: calls) — *Resolves database connection settings with decrypted credentials, target RAG DB, and mTLS params.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/alignment/postgres_alignment.py.md|postgres_alignment.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/alignment/postgres_alignment.py.md|postgres_alignment.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|postgres_db.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/postgres_db.py.md|postgres_db.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|postgres.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/lexical_store/postgres.py.md|postgres.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|postgres.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|postgres.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|pgvector.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/vector_store/pgvector.py.md|pgvector.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|HAS_POSTGRES]] (constant: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|assert_schema_allowed_in_database]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|close_pg_pool]] (function: belongs_to) — *Closes all connections across all active shared pools.*
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|get_pg_pool]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|get_schema_name]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|is_test_or_ephemeral_schema]] (function: belongs_to) — *Returns True when schema_name belongs to a test, mock, or ephemeral sandbox fixture.*
<!-- SYNC:END -->
