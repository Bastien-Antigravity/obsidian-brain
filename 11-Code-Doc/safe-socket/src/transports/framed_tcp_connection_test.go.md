---
source: safe-socket/src/transports/framed_tcp_connection_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-09-17 19:14:19.606705
microservice: safe-socket
tags:
- '#service/safe-socket'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: framed_tcp_connection_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/transports/framed_tcp_connection_test.go`.

> **Essential Process**:
> Unit tests verifying framed TCP connection read/write symmetry, payload integrity across varying buffer sizes, consecutive frame streams, and short buffer recovery.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
<<<<<<< HEAD
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessage]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetKeepAlive]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetNoDelay]] (method: calls)
=======
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessage]] (method: calls) — *HEARTBEAT UPDATE: Automatically skips frames with length 0.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: calls) — *HEARTBEAT UPDATE: Automatically skips frames with length 0.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetKeepAlive]] (method: calls) — *SetKeepAlive enables TCP keepalive with the specified period.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetNoDelay]] (method: calls) — *SetNoDelay controls Nagle's algorithm (true = disable Nagle, lower latency).*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.underlyingTCPConn]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.Close]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.SetReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.SetWriteDeadline]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.Write]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_server.go.md|Listen]] (function: calls) — *Listen creates a new FramedTCPListener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (same_package)
- [[safe-socket/src/transports/shm_connection.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (same_package)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Accept]] (method: calls) — *Accept waits for the next new remote UDP peer session and returns its demultiplexed socket.*
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Addr]] (method: calls)
- [[safe-socket/src/transports/udp_server.go.md|udp_server.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_ConsecutiveFrames]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_ShortBufferRecovery]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_TLSUnwrapAndCloseOnPartialWrite]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_WriteRead_VaryingSizes]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.Close]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.SetReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.SetWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.Write]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn]] (struct: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn]] (struct: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|frameCount]] (constant: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
