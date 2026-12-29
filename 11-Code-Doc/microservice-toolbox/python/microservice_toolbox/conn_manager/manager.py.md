---
microservice: 08-Squad-Agent
type: note
status: active
tags:
- '#service/08-Squad-Agent'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py`.

> **Essential Process**:
> NetworkManager handles reliable connection establishment with retries. Implements resilient strategies including backoff, jitter, and unified error reporting.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|Endpoint]] (class: calls) — *Immutable destination coordinates holding pre-formatted Address.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|ManagedConnection]] (class: calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_current_endpoint]] (function: calls) — *Returns the active Endpoint, refreshing from AppConfig if bound to a capability.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_emit_wiretap_lifecycle]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_reconnect_with_limit]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|connection.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|connection.py]] (same_package)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|reconnect]] (function: calls) — *Attempts to reconnect according to the parent NetworkManager's max_retries policy.*
- [[microservice-toolbox/python/microservice_toolbox/logger/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/logger.py.md|ensure_safe_logger]] (function: calls)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|connection.py]] (calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|connection.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|connection.py]] (same_package)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|ConnectionMode]] (class: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|NetworkManager]] (class: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|ReconnectMode]] (class: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|__init__]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|connect]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|connect_blocking]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|connect_capability]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|connect_non_blocking]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|connect_with_retry]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|effective_reconnect_mode]] (function: belongs_to) — *Returns configured reconnect_mode, defaulting max_retries == -1 to BACKGROUND and >= 0 to BLOCKING.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|establish_connection]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|get_next_delay]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|new_critical_strategy]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|new_network_manager]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|new_network_manager_with_config]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|new_network_manager_with_logger]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|new_performance_strategy]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|new_standard_strategy]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|run_reconnect]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|with_reconnect_mode]] (function: belongs_to) — *Explicitly sets operational write/receive recovery mode (BACKGROUND or BLOCKING).*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|client.py]] (calls)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|client.py]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (calls)
<!-- SYNC:END -->
