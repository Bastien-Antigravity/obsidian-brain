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
Automatically generated mirror for `safe-socket/src/transports/udp_connection.go`.

> **Essential Process**:
> Implements UDP datagram transport connection handling for safe-socket, supporting both connected client sockets and demultiplexed server session sockets.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.Close]] (method: defines_method)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.LocalAddr]] (method: defines_method) — *LocalAddr returns the local network address.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.ReadMessage]] (method: defines_method) — *ReadMessage for UDP reads a full datagram (up to 64KB) and returns it.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.Read]] (method: defines_method) — *Note: If 'p' is smaller than the incoming datagram, the excess data is discarded.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.RemoteAddr]] (method: defines_method) — *RemoteAddr returns the remote network address.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.SetDeadline]] (method: defines_method) — *SetDeadline sets the read and write deadlines.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.SetIdleTimeout]] (method: defines_method) — *SetIdleTimeout updates the internal idle timeout and refreshes current deadlines.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.SetReadDeadline]] (method: defines_method) — *SetReadDeadline sets the read deadline.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.SetWriteDeadline]] (method: defines_method) — *SetWriteDeadline sets the write deadline.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.Write]] (method: defines_method) — *Messages larger than 64KB will fail.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.enqueuePacket]] (method: defines_method)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.readSessionPacket]] (method: defines_method)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.refreshReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.refreshWriteDeadline]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (calls)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (same_package)
- [[safe-socket/src/transports/udp_client.go.md|udp_client.go]] (calls)
- [[safe-socket/src/transports/udp_client.go.md|udp_client.go]] (same_package)
- [[safe-socket/src/transports/udp_connection.go.md|NewTransientUdpSocket]] (function: belongs_to) — *fed by the listener's demultiplexer without mutating the listener's own read deadline.*
- [[safe-socket/src/transports/udp_connection.go.md|NewUdpSocket]] (function: belongs_to)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.Close]] (method: belongs_to)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.LocalAddr]] (method: belongs_to) — *LocalAddr returns the local network address.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.ReadMessage]] (method: belongs_to) — *ReadMessage for UDP reads a full datagram (up to 64KB) and returns it.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.Read]] (method: belongs_to) — *Note: If 'p' is smaller than the incoming datagram, the excess data is discarded.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.RemoteAddr]] (method: belongs_to) — *RemoteAddr returns the remote network address.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.SetDeadline]] (method: belongs_to) — *SetDeadline sets the read and write deadlines.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.SetIdleTimeout]] (method: belongs_to) — *SetIdleTimeout updates the internal idle timeout and refreshes current deadlines.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.SetReadDeadline]] (method: belongs_to) — *SetReadDeadline sets the read deadline.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.SetWriteDeadline]] (method: belongs_to) — *SetWriteDeadline sets the write deadline.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.Write]] (method: belongs_to) — *Messages larger than 64KB will fail.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.enqueuePacket]] (method: belongs_to)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.readSessionPacket]] (method: belongs_to)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.refreshReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.refreshWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket]] (struct: belongs_to) — *Note: UDP is unreliable and unordered unless wrapped with ReliableConnection.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket]] (struct: defines_method) — *Note: UDP is unreliable and unordered unless wrapped with ReliableConnection.*
- [[safe-socket/src/transports/udp_connection.go.md|udpMaxDatagramSize]] (constant: belongs_to)
- [[safe-socket/src/transports/udp_server.go.md|udp_server.go]] (calls)
- [[safe-socket/src/transports/udp_server.go.md|udp_server.go]] (same_package)
<!-- SYNC:END -->
