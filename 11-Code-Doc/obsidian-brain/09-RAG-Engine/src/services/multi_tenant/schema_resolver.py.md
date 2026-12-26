---
source: obsidian-brain/09-RAG-Engine/src/services/multi_tenant/schema_resolver.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:56:03.324374
---

# Mirror: schema_resolver.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/multi_tenant/schema_resolver.py`.

> **Essential Process**:
> Resolves PostgreSQL schema namespaces and caches active database schemas for multi-tenant RAG stores.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|config.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_db_settings]] (function: calls) — *Resolves database connection settings with decrypted credentials, target RAG DB, and mTLS params.*
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|get_pg_pool]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|is_test_or_ephemeral_schema]] (function: calls) — *Returns True when schema_name belongs to a test, mock, or ephemeral sandbox fixture.*
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|pg_pool.py]] (imports)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/schema_resolver.py.md|_split_cross_platform_parts]] (function: belongs_to) — *Splits path into components cross-platform on Windows, macOS, and Linux without manual replace.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/schema_resolver.py.md|get_cached_active_schemas]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/schema_resolver.py.md|register_active_schema]] (function: belongs_to) — *Dynamically register a newly accessed or created schema in the active schema cache.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/schema_resolver.py.md|resolve_schema_from_id]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/schema_resolver.py.md|resolve_schema_from_path]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
