---
source: obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:34.777771
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: interfaces.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py`.

> **Essential Process**:
> Backward-compatible shim re-exporting SquadEventBus from src.interfaces.event_bus and concrete event bus implementations from src.messaging.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/memory_store.py.md|add]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/memory_store.py.md|memory_store.py]] (same_package)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/eval_agent.py.md|eval_agent.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/core/start_squad.py.md|start_squad.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|DualSquadEventBus]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|EventDeduplicator]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|LocalEventBus]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|SquadEventBus]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|_get_subscribers]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|close]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|connect]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|is_duplicate]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|nats_callback]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|normalize_topic]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|publish]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|subscribe]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/interfaces/interfaces.py.md|unsubscribe]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
