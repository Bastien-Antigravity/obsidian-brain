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
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_CreateExtended]] (function: calls) — *export SafeSocket_CreateExtended*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_CreateWithTLS]] (function: calls) — *export SafeSocket_CreateWithTLS*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Listen]] (function: calls) — *export SafeSocket_Listen*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Open]] (function: calls) — *export SafeSocket_Open*
- [[safe-socket/safesock/python/safesocket/bridge.py.md|HAS_CREATE_WITH_TLS]] (constant: calls)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|bridge.py]] (imports)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|get_last_error]] (function: calls) — *Retrieves the thread-local error message from libsafesocket.*
- [[safe-socket/safesock/python/safesocket/connection.py.md|SafeSocketConnection]] (class: calls) — *Represents an active peer connection returned by accept().*
- [[safe-socket/safesock/python/safesocket/connection.py.md|_SafeSocketHandleBase]] (class: calls) — *Shared FFI handle I/O, deadline, and RAII cleanup implementation.*
- [[safe-socket/safesock/python/safesocket/connection.py.md|connection.py]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|SafeSocket]] (class: belongs_to) — *High-level Socket manager for Clients and Servers.*
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|__enter__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|__init__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|accept]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|create]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|create_with_config]] (function: belongs_to) — *safe:ignore: compat:reexport*
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|listen]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|open]] (function: belongs_to)
<!-- SYNC:END -->
