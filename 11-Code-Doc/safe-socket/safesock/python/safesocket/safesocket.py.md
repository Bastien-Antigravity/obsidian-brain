---
microservice: safe-socket
type: note
status: active
tags:
- '#service/safe-socket'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `safe-socket/safesock/python/safesocket/safesocket.py`.

> **Essential Process**:
> Python wrapper for libsafesocket. Provides native access to the safe-socket ecosystem, allowing high-performance, resilient network connections across multiple protocols.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Accept]] (function: calls) — *export SafeSocket_Accept*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Close]] (function: calls) — *export SafeSocket_Close*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_CreateExtended]] (function: calls) — *export SafeSocket_CreateExtended*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Listen]] (function: calls) — *export SafeSocket_Listen*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Open]] (function: calls) — *export SafeSocket_Open*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Receive]] (function: calls) — *export SafeSocket_Receive*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Send]] (function: calls) — *export SafeSocket_Send*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetDeadline]] (function: calls) — *export SafeSocket_SetDeadline*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetIdleTimeout]] (function: calls) — *export SafeSocket_SetIdleTimeout*
- [[safe-socket/safesock/python/safesocket/bridge.py.md|bridge.py]] (imports)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|bridge.py]] (same_package)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|get_last_error]] (function: calls) — *Retrieves the thread-local error message from libsafesocket.*
- [[safe-socket/safesock/python/safesocket/connection.py.md|SafeSocketConnection]] (class: calls) — *Represents an active connection returned by accept().*
- [[safe-socket/safesock/python/safesocket/connection.py.md|connection.py]] (imports)
- [[safe-socket/safesock/python/safesocket/connection.py.md|connection.py]] (same_package)
- [[safe-socket/safesock/python/safesocket/errors.py.md|SafeSocketError]] (class: calls) — *Base exception for SafeSocket operations.*
- [[safe-socket/safesock/python/safesocket/errors.py.md|errors.py]] (imports)
- [[safe-socket/safesock/python/safesocket/errors.py.md|errors.py]] (same_package)
- [[safe-socket/safesock/python/safesocket/models.py.md|SocketConfig]] (class: calls)
- [[safe-socket/safesock/python/safesocket/models.py.md|models.py]] (imports)
- [[safe-socket/safesock/python/safesocket/models.py.md|models.py]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|SafeSocket]] (class: belongs_to) — *High-level Socket manager for Clients and Servers.*
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|__del__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|__enter__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|__exit__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|__init__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|accept]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|close]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|create]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|create_with_config]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|listen]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|open]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|receive]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|send]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|set_deadline]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|set_idle_timeout]] (function: belongs_to)
<!-- SYNC:END -->
