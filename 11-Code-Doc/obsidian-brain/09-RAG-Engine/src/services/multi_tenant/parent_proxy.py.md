---
source: obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:56:03.319043
---

# Mirror: parent_proxy.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py`.

> **Essential Process**:
> Multi-tenant parent store proxy routing raw parent chunk content and file hash tracking across repository-specific PostgreSQL schemas.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|delete_by_brain]] (function: calls) — *Removes all parent and file_hashes records belonging to a specific brain partition.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|delete_by_source]] (function: calls) — *Deletes all parent content associated with a source path in PostgreSQL.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|get_all_file_hashes]] (function: calls) — *Retrieves all stored file hashes from the database as a dictionary {source_path: file_hash}.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|get_parent]] (function: calls) — *Retrieves the raw content for a specific chunk ID from PostgreSQL.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|get_source_content]] (function: calls) — *Reconstructs indexed file content from parent chunks for diskless production containers.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|is_file_changed]] (function: calls) — *Checks if a file's hash differs from the stored version (Differential Indexing).*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|reset_store]] (function: calls) — *Resets the parent store in PostgreSQL by dropping table records.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|store_parent]] (function: calls) — *Stores the raw content associated with a chunk ID in PostgreSQL.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|store_parents_batch]] (function: calls) — *Stores a batch of chunk objects in a single transaction in PostgreSQL.*
- [[obsidian-brain/09-RAG-Engine/src/services/parent_store/postgres.py.md|update_file_hash]] (function: calls) — *Updates the stored hash for a file after successful indexing.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|MultiTenantParentStoreProxy]] (class: belongs_to) — *Routes parent raw content storage operations to schema-specific PostgresParentStore instances.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|_get_active_schemas]] (function: belongs_to) — *Retrieves all active database schemas with 30s TTL caching.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|_get_store]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|_probe]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|_resolve_schema]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|_resolve_schema_from_id]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|delete_by_brain]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|delete_by_source]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|get_all_file_hashes]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|get_parent]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|get_source_content]] (function: belongs_to) — *Reconstructs indexed file content across repository schemas when local disk is unavailable.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|is_file_changed]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|ping]] (function: belongs_to) — *Runs a lightweight SELECT 1 probe on the shared PostgreSQL pool.*
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|reset_store]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|store_parent]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|store_parents_batch]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|update_file_hash]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/multi_tenant/parent_proxy.py.md|update_metadata]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
