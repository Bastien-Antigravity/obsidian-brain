---
source: obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:55:38.746088
---

# Mirror: postgres_store.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py`.

> **Essential Process**:
> Persistent PostgreSQL short-term memory store saving conversation turns and squad chat logs with strict schema and brain_id partition isolation.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/lib/pg_pool.py.md|assert_schema_allowed_in_database]] (function: calls) — *Cold-path fail-fast guard refusing test/ephemeral schema creation inside obsidiandb or maindb.*
- [[obsidian-brain/08-Squad-Agent/src/lib/pg_pool.py.md|pg_pool.py]] (imports)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/fleet/convert_agents.py.md|convert_agents.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py.md|PostgresMemoryStore]] (class: belongs_to) — *Persistent short-term memory store isolated by schema and brain_id.*
- [[obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py.md|_init_db]] (function: belongs_to) — *Declares and builds the conversation_turns table if not already present.*
- [[obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py.md|add]] (function: belongs_to) — *Persists a new message turn to the database.*
- [[obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py.md|clear]] (function: belongs_to) — *Purges conversation history for the specified session strictly within this brain partition.*
- [[obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py.md|delete_by_brain]] (function: belongs_to) — *Purges conversation turns and chat logs for a brain partition, ensuring zero state pollution.*
- [[obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py.md|retrieve]] (function: belongs_to) — *Retrieves and returns the last limit conversation turns strictly isolated by session_id and brain_id.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
