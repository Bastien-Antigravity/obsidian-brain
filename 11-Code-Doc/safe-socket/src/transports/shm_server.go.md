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
Automatically generated mirror for `safe-socket/src/transports/shm_server.go`.

> **Essential Process**:
> Implements server listener handling for shared memory (SHM) point-to-point IPC.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/transport.go.md|transport.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.LocalAddr]] (method: calls) — *Caller must hold s.readMu. On partial-header timeout, buffered prefix bytes stay*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/shm_connection.go.md|NewShmTransport]] (function: calls)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.newSessionHandle]] (method: calls)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (same_package)
- [[safe-socket/src/transports/shm_server.go.md|ShmListener.Accept]] (method: defines_method)
- [[safe-socket/src/transports/shm_server.go.md|ShmListener.Addr]] (method: defines_method)
- [[safe-socket/src/transports/shm_server.go.md|ShmListener.Close]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (calls)
- [[safe-socket/src/transports/benchmark_test.go.md|benchmark_test.go]] (calls)
- [[safe-socket/src/transports/benchmark_test.go.md|benchmark_test.go]] (same_package)
- [[safe-socket/src/transports/shm_server.go.md|ListenShm]] (function: belongs_to) — *ListenShm creates (or opens) the SHM file with default 0600 permissions and prepares it for a client.*
- [[safe-socket/src/transports/shm_server.go.md|ShmListener.Accept]] (method: belongs_to)
- [[safe-socket/src/transports/shm_server.go.md|ShmListener.Addr]] (method: belongs_to)
- [[safe-socket/src/transports/shm_server.go.md|ShmListener.Close]] (method: belongs_to)
- [[safe-socket/src/transports/shm_server.go.md|ShmListener]] (struct: belongs_to) — *ShmListener implements interfaces.TransportListener for Shared Memory.*
- [[safe-socket/src/transports/shm_server.go.md|ShmListener]] (struct: defines_method) — *ShmListener implements interfaces.TransportListener for Shared Memory.*
<!-- SYNC:END -->
