---
source: safe-socket/src/facade/reliable_connection_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-13T17:30:58.614117+00:00
---

# Mirror: reliable_connection_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/facade/reliable_connection_test.go`.

> **Essential Process**:
> Unit and fault-injection tests for ReliableConnection (RUDP), validating strict in-order sliding-window packet delivery, duplicate suppression, concurrent read serialization, terminal ErrDeliveryFailed reporting, and synchronous retryLoop goroutine shutdown.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/reliable_connection.go.md|NewReliableConnection]] (function: calls)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Close]] (method: calls)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.ReadMessage]] (method: calls)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Read]] (method: calls)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Write]] (method: calls)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.retryLoop]] (method: calls)
- [[safe-socket/src/facade/reliable_connection.go.md|reliable_connection.go]] (same_package)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.Close]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.LocalAddr]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.ReadMessage]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.Read]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.RemoteAddr]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.SetDeadline]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.SetIdleTimeout]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.SetReadDeadline]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.SetWriteDeadline]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.Write]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.pushData]] (method: defines_method)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|IsDeliveryUnknown]] (function: calls) — *IsDeliveryUnknown reports whether err represents a partial or uncertain transport write.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: calls) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (imports)
- [[safe-socket/src/transports/shm_client.go.md|shm_client.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (imports)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/reliable_connection_test.go.md|TestReliableConnection_InOrderDeliveryAndDeduplication]] (function: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|TestReliableConnection_InitialWriteFailureRollbackAndDeliveryUnknown]] (function: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|TestReliableConnection_MaxRetriesTransitionsToErrDeliveryFailed]] (function: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.Close]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.LocalAddr]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.ReadMessage]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.Read]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.RemoteAddr]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.SetDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.SetIdleTimeout]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.SetReadDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.SetWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.Write]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn.pushData]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn]] (struct: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|mockPacketConn]] (struct: defines_method)
- [[safe-socket/src/facade/reliable_connection_test.go.md|newMockPacketConn]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
