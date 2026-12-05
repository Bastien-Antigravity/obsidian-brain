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
Automatically generated mirror for `safe-socket/src/transports/udp_server.go`.

> **Essential Process**:
> Implements UDP listener handling with full 64KB datagram reads and per-peer session demultiplexing so multi-packet and RUDP conversations stay routed to their active session connection.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/transport.go.md|transport.go]] (imports)
<<<<<<< HEAD
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.LocalAddr]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadBuffer]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteBuffer]] (method: calls)
=======
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.LocalAddr]] (method: calls) — *LocalAddr returns the local network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadBuffer]] (method: calls) — *SetReadBuffer sets the size of the operating system's receive buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteBuffer]] (method: calls) — *SetWriteBuffer sets the size of the operating system's transmit buffer.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/shm_connection.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (same_package)
- [[safe-socket/src/transports/udp_connection.go.md|NewTransientUdpSocket]] (function: calls) — *fed by the listener's demultiplexer without mutating the listener's own read deadline.*
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.enqueuePacket]] (method: calls)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (same_package)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Accept]] (method: defines_method) — *Accept waits for the next new remote UDP peer session and returns its demultiplexed socket.*
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Addr]] (method: defines_method)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Close]] (method: defines_method)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.demuxLoop]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (calls)
- [[safe-socket/src/transports/benchmark_test.go.md|benchmark_test.go]] (calls)
- [[safe-socket/src/transports/benchmark_test.go.md|benchmark_test.go]] (same_package)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (calls)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (calls)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (same_package)
- [[safe-socket/src/transports/heartbeat_test.go.md|heartbeat_test.go]] (calls)
- [[safe-socket/src/transports/heartbeat_test.go.md|heartbeat_test.go]] (same_package)
- [[safe-socket/src/transports/oom_test.go.md|oom_test.go]] (calls)
- [[safe-socket/src/transports/oom_test.go.md|oom_test.go]] (same_package)
- [[safe-socket/src/transports/udp_server.go.md|ListenUDP]] (function: belongs_to)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Accept]] (method: belongs_to) — *Accept waits for the next new remote UDP peer session and returns its demultiplexed socket.*
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Addr]] (method: belongs_to)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Close]] (method: belongs_to)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.demuxLoop]] (method: belongs_to)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener]] (struct: belongs_to) — *UdpListener implements interfaces.TransportListener for UDP with per-peer session demultiplexing.*
- [[safe-socket/src/transports/udp_server.go.md|UdpListener]] (struct: defines_method) — *UdpListener implements interfaces.TransportListener for UDP with per-peer session demultiplexing.*
- [[safe-socket/src/transports/zombie_test.go.md|zombie_test.go]] (calls)
- [[safe-socket/src/transports/zombie_test.go.md|zombie_test.go]] (same_package)
<!-- SYNC:END -->
