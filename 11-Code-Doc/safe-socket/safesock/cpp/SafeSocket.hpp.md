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
Automatically generated mirror for `safe-socket/safesock/cpp/SafeSocket.hpp`.

> **Essential Process**:
> C++ header-only client/server wrapper for the safe-socket library, providing RAII connection management, deduplicated handle I/O, exact-size ReceiveAlloc, and 3-state write outcome semantics over the libsafesocket C ABI v1.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Accept]] (function: calls) — *export SafeSocket_Accept*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Close]] (function: calls) — *export SafeSocket_Close*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_CreateWithTLS]] (function: calls) — *export SafeSocket_CreateWithTLS*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_FreeBuffer]] (function: calls) — *export SafeSocket_FreeBuffer*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_GetSocketError]] (function: calls) — *export SafeSocket_GetSocketError*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Listen]] (function: calls) — *export SafeSocket_Listen*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Open]] (function: calls) — *export SafeSocket_Open*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_ReceiveAlloc]] (function: calls) — *export SafeSocket_ReceiveAlloc*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Receive]] (function: calls) — *export SafeSocket_Receive*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SendEx]] (function: calls) — *export SafeSocket_SendEx*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetDeadline]] (function: calls) — *export SafeSocket_SetDeadline*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetIdleTimeout]] (function: calls) — *export SafeSocket_SetIdleTimeout*
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|DeliveryUnknownError.DeliveryUnknownError]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|DeliveryUnknownError.bytes_written]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.SafeSocket]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.accept]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.listen]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.open]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocketConnection.SafeSocketConnection]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocketError.SafeSocketError]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.SocketHandleBase]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.close]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.getLastError]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.receive]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.receive_alloc]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.send]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.send_with_outcome]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.set_deadline]] (method: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.set_idle_timeout]] (method: defines_method)
- [[safe-socket/safesock/python/safesocket/connection.py.md|close]] (function: calls)
- [[safe-socket/safesock/python/safesocket/connection.py.md|send_with_outcome]] (function: calls) — *Writes a frame and returns (status_code, bytes_written, error_message).*

### 🔌 Consumers (Inbound)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|BufferGuard]] (struct: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|DeliveryUnknownError.DeliveryUnknownError]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|DeliveryUnknownError.bytes_written]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|DeliveryUnknownError]] (class: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|DeliveryUnknownError]] (class: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SAFESOCKET_HPP]] (macro: belongs_to) — *ifndef SAFESOCKET_HPP*
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.SafeSocket]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.accept]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.listen]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.open]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocketConnection.SafeSocketConnection]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocketConnection]] (class: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocketConnection]] (class: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocketError.SafeSocketError]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocketError]] (class: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocketError]] (class: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket]] (class: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket]] (class: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketConfig]] (struct: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.SocketHandleBase]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.close]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.getLastError]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.receive]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.receive_alloc]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.send]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.send_with_outcome]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.set_deadline]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.set_idle_timeout]] (method: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase]] (class: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase]] (class: defines_method)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|WriteOutcome]] (struct: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|create]] (function: belongs_to)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|create_with_config]] (function: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|lib.rs]] (calls)
<!-- SYNC:END -->
