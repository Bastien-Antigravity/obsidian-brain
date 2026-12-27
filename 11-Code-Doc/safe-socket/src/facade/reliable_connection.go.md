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
Automatically generated mirror for `safe-socket/src/facade/reliable_connection.go`.

> **Essential Process**:
> Implements a lightweight Reliable UDP (RUDP) framing layer over connectionless transports, providing sequencing, ACKs, retransmission, and duplicate packet deduplication.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Close]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.ReadMessage]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Read]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Write]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.handleRemoteAck]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.performRetries]] (method: defines_method) — *was exceeded (transitioning the connection to terminal ErrDeliveryFailed).*
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.readOrdered]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.retryLoop]] (method: defines_method)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.sendAck]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: calls) — *skips 0-length heartbeat frames, and closes the stream fail-closed on incomplete body reads.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: calls) — *can never desynchronize the stream.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|IsDeliveryUnknown]] (function: calls) — *IsDeliveryUnknown reports whether err represents a partial or uncertain transport write.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/reliable_connection.go.md|NewReliableConnection]] (function: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Close]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.ReadMessage]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Read]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.Write]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.handleRemoteAck]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.performRetries]] (method: belongs_to) — *was exceeded (transitioning the connection to terminal ErrDeliveryFailed).*
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.readOrdered]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.retryLoop]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection.sendAck]] (method: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection]] (struct: belongs_to) — *- Duplicate suppression and terminal ErrDeliveryFailed reporting*
- [[safe-socket/src/facade/reliable_connection.go.md|ReliableConnection]] (struct: defines_method) — *- Duplicate suppression and terminal ErrDeliveryFailed reporting*
- [[safe-socket/src/facade/reliable_connection.go.md|RudpHeaderSize]] (constant: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|RudpTypeAck]] (constant: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|RudpTypeData]] (constant: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|pendingPacket]] (struct: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|rudpMaxPayloadSize]] (constant: belongs_to)
- [[safe-socket/src/facade/reliable_connection.go.md|rudpMaxWindow]] (constant: belongs_to)
- [[safe-socket/src/facade/reliable_connection_test.go.md|reliable_connection_test.go]] (calls)
- [[safe-socket/src/facade/reliable_connection_test.go.md|reliable_connection_test.go]] (same_package)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (calls)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (same_package)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (calls)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (same_package)
<!-- SYNC:END -->
