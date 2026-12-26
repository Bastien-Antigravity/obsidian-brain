---
source: safe-socket/safesock/python/safesocket/connection.py
workspace: safe-socket
type: code-mirror
status: auto-generated
<<<<<<< HEAD
last_sync: 2026-12-02T18:15:10.576042
=======
last_sync: 2026-11-29T15:48:57.467387
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
---

# Mirror: connection.py

## 📝 Description
Automatically generated mirror for `safe-socket/safesock/python/safesocket/connection.py`.

> **Essential Process**:
> Defines the shared handle I/O base and SafeSocketConnection representing an accepted server-side peer connection, providing framed send/receive I/O (including dynamic SafeSocket_ReceiveAlloc), deadline management, and RAII context-manager cleanup.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Close]] (function: calls) — *export SafeSocket_Close*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_FreeBuffer]] (function: calls) — *export SafeSocket_FreeBuffer*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_ReceiveAlloc]] (function: calls) — *export SafeSocket_ReceiveAlloc*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Receive]] (function: calls) — *export SafeSocket_Receive*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SendEx]] (function: calls) — *export SafeSocket_SendEx*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_Send]] (function: calls) — *export SafeSocket_Send*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetDeadline]] (function: calls) — *export SafeSocket_SetDeadline*
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_SetIdleTimeout]] (function: calls) — *export SafeSocket_SetIdleTimeout*
- [[safe-socket/safesock/python/safesocket/bridge.py.md|HAS_RECEIVE_ALLOC]] (constant: calls)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|HAS_SEND_EX]] (constant: calls)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|bridge.py]] (imports)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|get_last_error]] (function: calls) — *Retrieves the thread-local error message from libsafesocket.*

### 🔌 Consumers (Inbound)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.hpp]] (calls)
- [[safe-socket/safesock/python/safesocket/connection.py.md|SafeSocketConnection]] (class: belongs_to) — *Represents an active peer connection returned by accept().*
- [[safe-socket/safesock/python/safesocket/connection.py.md|_SafeSocketHandleBase]] (class: belongs_to) — *Shared FFI handle I/O, deadline, and RAII cleanup implementation.*
- [[safe-socket/safesock/python/safesocket/connection.py.md|__del__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/connection.py.md|__enter__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/connection.py.md|__exit__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/connection.py.md|__init__]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/connection.py.md|close]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/connection.py.md|receive]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/connection.py.md|send]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/connection.py.md|send_with_outcome]] (function: belongs_to) — *Writes a frame and returns (status_code, bytes_written, error_message).*
- [[safe-socket/safesock/python/safesocket/connection.py.md|set_deadline]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/connection.py.md|set_idle_timeout]] (function: belongs_to)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|safesocket.py]] (calls)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|safesocket.py]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
