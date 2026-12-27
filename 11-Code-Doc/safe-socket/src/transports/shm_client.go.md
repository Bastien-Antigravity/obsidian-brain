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
Automatically generated mirror for `safe-socket/src/transports/shm_client.go`.

> **Essential Process**:
> Implements client initialization and memory-mapping for shared memory (SHM) connections.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: calls) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/heartbeat_restart_test.go.md|heartbeat_restart_test.go]] (imports)
- [[safe-socket/src/facade/reliable_connection_test.go.md|reliable_connection_test.go]] (imports)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (calls)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (imports)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (imports)
- [[safe-socket/src/transports/benchmark_test.go.md|benchmark_test.go]] (calls)
- [[safe-socket/src/transports/benchmark_test.go.md|benchmark_test.go]] (same_package)
- [[safe-socket/src/transports/shm_client.go.md|ConnectShmWithPerm]] (function: belongs_to) — *increments SessionGen, and resets the ring cursors.*
- [[safe-socket/src/transports/shm_client.go.md|ConnectShm]] (function: belongs_to) — *ConnectShm opens the SHM backing file with default 0600 permissions and attaches exclusively.*
- [[safe-socket/src/transports/shm_ownership_test.go.md|shm_ownership_test.go]] (calls)
- [[safe-socket/src/transports/shm_ownership_test.go.md|shm_ownership_test.go]] (same_package)
<!-- SYNC:END -->
