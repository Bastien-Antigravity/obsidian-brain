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
Automatically generated mirror for `safe-socket/cmd/libsafesocket/main.go`.

> **Essential Process**:
> Exports C-compatible shared library symbols (libsafesocket) for polyglot consumers (Python, Rust, C++) to interact with safe-socket over the standard C ABI.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/cgo_bridge/initialize.go.md|initialize.go]] (imports)
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Error]] (method: calls) — *Error returns a formatted diagnostic message including the partial wire byte count.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (imports)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (imports)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Accept]] (function: belongs_to) — *export SafeSocket_Accept*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Close]] (function: belongs_to) — *export SafeSocket_Close*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_CreateExtended]] (function: belongs_to) — *export SafeSocket_CreateExtended*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_CreateWithTLS]] (function: belongs_to) — *export SafeSocket_CreateWithTLS*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Create]] (function: belongs_to) — *export SafeSocket_Create*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_FreeBuffer]] (function: belongs_to) — *export SafeSocket_FreeBuffer*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_FreeString]] (function: belongs_to) — *export SafeSocket_FreeString*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_GetABIVersion]] (function: belongs_to) — *export SafeSocket_GetABIVersion*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_GetSocketError]] (function: belongs_to) — *export SafeSocket_GetSocketError*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Listen]] (function: belongs_to) — *export SafeSocket_Listen*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Open]] (function: belongs_to) — *export SafeSocket_Open*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_ReceiveAlloc]] (function: belongs_to) — *export SafeSocket_ReceiveAlloc*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Receive]] (function: belongs_to) — *export SafeSocket_Receive*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SendEx]] (function: belongs_to) — *export SafeSocket_SendEx*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Send]] (function: belongs_to) — *export SafeSocket_Send*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetDeadline]] (function: belongs_to) — *export SafeSocket_SetDeadline*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetIdleTimeout]] (function: belongs_to) — *export SafeSocket_SetIdleTimeout*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetTelemetryEnabled]] (function: belongs_to) — *export SafeSocket_SetTelemetryEnabled*
- [[safe-socket/cmd/libsafesocket/main.go.md|main]] (function: belongs_to)
- [[safe-socket/cmd/libsafesocket/main.go.md|optionalGoString]] (function: belongs_to)
- [[safe-socket/cmd/libsafesocket/main.go.md|setError]] (function: belongs_to)
- [[safe-socket/cmd/libsafesocket/main.go.md|validateCBuffer]] (function: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.hpp]] (calls)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|bridge.py]] (calls)
- [[safe-socket/safesock/python/safesocket/connection.py.md|connection.py]] (calls)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|safesocket.py]] (calls)
<!-- SYNC:END -->
