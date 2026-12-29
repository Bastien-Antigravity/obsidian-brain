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
Automatically generated mirror for `microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py`.

> **Essential Process**:
> ManagedConnection wraps a connection and handles automatic reconnection. Provides a 'self-healing' interface that triggers background recovery upon failure.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|establish_connection]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|get_next_delay]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|manager.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|manager.py]] (same_package)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|get_local_service]] (function: calls) — *Returns the canonical service identifier for this Python process.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|is_enabled]] (function: calls) — *Returns whether real-time connection tracking is active.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|record_event]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|wiretap.py]] (imports)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|Endpoint]] (class: belongs_to) — *Immutable destination coordinates holding pre-formatted Address.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|ManagedConnection]] (class: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|__init__]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_current_endpoint]] (function: belongs_to) — *Returns the active Endpoint, refreshing from AppConfig if bound to a capability.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_dial_once]] (function: belongs_to) — *Performs a single serialized dial attempt without backoff sleep.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_emit_wiretap_io]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_emit_wiretap_lifecycle]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_ensure_connected]] (function: belongs_to) — *Ensures an active socket exists using the configured ReconnectMode.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_invalidate_conn]] (function: belongs_to) — *Atomically invalidates and closes failed_conn if it is still the active socket.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_log_reconnect_failure]] (function: belongs_to) — *Logs reconnect failures at WARNING every 30s (first attempt immediately) and DEBUG in-between.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_reconnect_with_limit]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_sync_app_config]] (function: belongs_to) — *Executes 3-strike AppConfig synchronization when bound to distributed-config.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_trigger_background_reconnect]] (function: belongs_to) — *Spawns at most one background reconnect worker honoring nm.max_retries.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_use_background_reconnect]] (function: belongs_to) — *Returns True when operational recovery uses non-blocking BACKGROUND mode.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|_worker]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|close]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|get_endpoint]] (function: belongs_to) — *Returns current target coordinates.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|receive]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|reconnect]] (function: belongs_to) — *Attempts to reconnect according to the parent NetworkManager's max_retries policy.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|update_endpoint]] (function: belongs_to) — *Atomically updates the connection target coordinates.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|write]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|manager.py]] (calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|manager.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|manager.py]] (same_package)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|client.py]] (calls)
<!-- SYNC:END -->
