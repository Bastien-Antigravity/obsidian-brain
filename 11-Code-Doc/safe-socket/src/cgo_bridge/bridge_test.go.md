---
source: safe-socket/src/cgo_bridge/bridge_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T18:18:09.352979+00:00
---

# Mirror: bridge_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/cgo_bridge/bridge_test.go`.

> **Essential Process**:
> Unit tests for the CGO bridge handle registry, lifecycle operations, 3-state SendEx write classification, bounded/allocated Receive, and timeout validation.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/cgo_bridge/bridge_test.go.md|stubPartialConn.Close]] (method: defines_method)
- [[safe-socket/src/cgo_bridge/bridge_test.go.md|stubPartialConn.Write]] (method: defines_method)
- [[safe-socket/src/cgo_bridge/initialize.go.md|Get]] (function: calls) — *Get retrieves a value from the registry.*
- [[safe-socket/src/cgo_bridge/initialize.go.md|Register]] (function: calls) — *Register stores a socket/connection and returns a strictly positive int32 handle.*
- [[safe-socket/src/cgo_bridge/initialize.go.md|Unregister]] (function: calls) — *Unregister removes a handle from the registry.*
- [[safe-socket/src/cgo_bridge/initialize.go.md|initialize.go]] (same_package)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/interfaces/logger_test.go.md|logger_test.go]] (imports)
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Accept]] (method: calls) — *and upgrades remote or TLS peers to mTLS while permitting local plaintext peers.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: calls) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (imports)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetDeadline]] (method: calls) — *SetDeadline sets the read and write deadlines associated with the connection.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetIdleTimeout]] (method: calls) — *SetIdleTimeout updates the internal idle timeout and refreshes current deadlines.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_server.go.md|Listen]] (function: calls) — *Listen creates a new FramedTCPListener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (imports)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (imports)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/cgo_bridge/bridge_test.go.md|TestBridge_CreateSendExReceiveAllocAndValidation]] (function: belongs_to)
- [[safe-socket/src/cgo_bridge/bridge_test.go.md|TestHandleRegistry_StrictlyPositiveAndWrapSafe]] (function: belongs_to)
- [[safe-socket/src/cgo_bridge/bridge_test.go.md|stubPartialConn.Close]] (method: belongs_to)
- [[safe-socket/src/cgo_bridge/bridge_test.go.md|stubPartialConn.Write]] (method: belongs_to)
- [[safe-socket/src/cgo_bridge/bridge_test.go.md|stubPartialConn]] (struct: belongs_to)
- [[safe-socket/src/cgo_bridge/bridge_test.go.md|stubPartialConn]] (struct: defines_method)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
