---
source: obsidian-brain/09-RAG-Engine/src/core/config.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-09-17T06:24:01.776908
---

# Mirror: config.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/core/config.py`.

> **Essential Process**:
> Dynamic configuration accessors for 09-RAG-Engine. Replaces static dataclasses with dynamic accessors that read directly from microservice_toolbox.config.loader.AppConfig and distributed-config, with runtime hyperparameter overrides backed by PostgreSQL schema `09-RAG-Engine.configuration`.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|_decrypt_secret_val]] (function: belongs_to) — *Safely decrypts an ENC(...) token using the AppConfig decrypt_secret method if available.*
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|_is_db_enabled]] (function: belongs_to) — *Checks if database connection capability is configured (guards against auto-specced mocks).*
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_dashboard_settings]] (function: belongs_to) — *Resolves web dashboard configuration.*
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_db_settings]] (function: belongs_to) — *Resolves database connection settings with decrypted credentials, target RAG DB, and mTLS params.*
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_enrichment_settings]] (function: belongs_to) — *Resolves LLM enrichment configuration with automatic secret decryption.*
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_mcp_settings]] (function: belongs_to) — *Resolves FastMCP network, authentication, CORS, and protocol configuration.*
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_query_engine_settings]] (function: belongs_to) — *Resolves hybrid search, fusion, and reranker settings (config file overrides DB defaults).*
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_rag_setting]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_test_db_name]] (function: belongs_to) — *Resolves the ecosystem test database name from capabilities.timescale_db.test_db_name (strictly never obsidiandb/main...*
- [[obsidian-brain/09-RAG-Engine/src/core/config.py.md|get_watch_settings]] (function: belongs_to) — *Resolves filesystem watcher configuration.*
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|pg_pool.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|pg_pool.py]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
