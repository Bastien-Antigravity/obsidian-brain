---
microservice: microservice-toolbox
type: note
status: active
tags:
- '#service/microservice-toolbox'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `microservice-toolbox/python/microservice_toolbox/messaging/connector.py`.

> **Essential Process**:
> Asynchronous client connector establishing robust NATS connections with lifecycle event logging.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/logger/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/logger.py.md|ensure_safe_logger]] (function: calls)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/python/microservice_toolbox/messaging/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|_CLOSING_LOCK]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|_consume_closing]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|close_gracefully]] (function: belongs_to) — *Marks the NATS client as intentionally closing and awaits nc.close().*
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|closed_cb]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|connect]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|disconnected_cb]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|drain_gracefully]] (function: belongs_to) — *Marks the NATS client as intentionally closing and awaits nc.drain().*
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|mark_closing]] (function: belongs_to) — *Marks a NATS client as intentionally closing so closed_cb logs LOGOUT instead of ERROR.*
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|reconnected_cb]] (function: belongs_to)
<!-- SYNC:END -->
