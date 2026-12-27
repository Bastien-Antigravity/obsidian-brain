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
Automatically generated mirror for `safe-socket/src/transports/framed_tcp_connection.go`.

> **Essential Process**:
> Implements length-prefixed TCP streaming transport (FramedTCPSocket), framing application payloads with 4-byte big-endian integers and handling framed packet read and write streams with idle deadline refreshes.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ImplementsSerializedFrameWrite]] (method: defines_method) — *length-prefixed frames under writeMu, avoiding redundant outer write mutexes.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.LocalAddr]] (method: defines_method) — *LocalAddr returns the local network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessageBounded]] (method: defines_method) — *allocating the payload buffer or consuming the 4-byte header.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessage]] (method: defines_method) — *Automatically skips 0-length heartbeat frames and fails closed on truncated bodies.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: defines_method) — *skips 0-length heartbeat frames, and closes the stream fail-closed on incomplete body reads.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.RemoteAddr]] (method: defines_method) — *RemoteAddr returns the remote network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetDeadline]] (method: defines_method) — *SetDeadline sets the read and write deadlines associated with the connection.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetIdleTimeout]] (method: defines_method) — *SetIdleTimeout updates the internal idle timeout and refreshes current deadlines.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetKeepAlive]] (method: defines_method) — *SetKeepAlive enables TCP keepalive with the specified period.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetNoDelay]] (method: defines_method) — *SetNoDelay controls Nagle's algorithm (true = disable Nagle, lower latency).*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadBuffer]] (method: defines_method) — *SetReadBuffer sets the size of the operating system's receive buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadDeadline]] (method: defines_method) — *SetReadDeadline sets the deadline for future Read calls.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteBuffer]] (method: defines_method) — *SetWriteBuffer sets the size of the operating system's transmit buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteDeadline]] (method: defines_method) — *SetWriteDeadline sets the deadline for future Write calls.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: defines_method) — *can never desynchronize the stream.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.peekFrameHeader]] (method: defines_method) — *and returns io.ErrUnexpectedEOF.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.refreshReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.refreshWriteDeadline]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.underlyingTCPConn]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Error]] (method: defines_method) — *Error returns a formatted diagnostic message including the partial wire byte count.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: defines_method) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Unwrap]] (method: defines_method) — *Unwrap exposes the underlying transport error for errors.Is / errors.As matching.*

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/heartbeat_restart_test.go.md|heartbeat_restart_test.go]] (calls)
- [[safe-socket/src/facade/reliable_connection.go.md|reliable_connection.go]] (calls)
- [[safe-socket/src/facade/reliable_connection.go.md|reliable_connection.go]] (imports)
- [[safe-socket/src/facade/reliable_connection_test.go.md|reliable_connection_test.go]] (calls)
- [[safe-socket/src/facade/reliable_connection_test.go.md|reliable_connection_test.go]] (imports)
- [[safe-socket/src/transports/benchmark_test.go.md|benchmark_test.go]] (calls)
- [[safe-socket/src/transports/benchmark_test.go.md|benchmark_test.go]] (same_package)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (calls)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (calls)
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ImplementsSerializedFrameWrite]] (method: belongs_to) — *length-prefixed frames under writeMu, avoiding redundant outer write mutexes.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.LocalAddr]] (method: belongs_to) — *LocalAddr returns the local network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessageBounded]] (method: belongs_to) — *allocating the payload buffer or consuming the 4-byte header.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessage]] (method: belongs_to) — *Automatically skips 0-length heartbeat frames and fails closed on truncated bodies.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: belongs_to) — *skips 0-length heartbeat frames, and closes the stream fail-closed on incomplete body reads.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.RemoteAddr]] (method: belongs_to) — *RemoteAddr returns the remote network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetDeadline]] (method: belongs_to) — *SetDeadline sets the read and write deadlines associated with the connection.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetIdleTimeout]] (method: belongs_to) — *SetIdleTimeout updates the internal idle timeout and refreshes current deadlines.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetKeepAlive]] (method: belongs_to) — *SetKeepAlive enables TCP keepalive with the specified period.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetNoDelay]] (method: belongs_to) — *SetNoDelay controls Nagle's algorithm (true = disable Nagle, lower latency).*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadBuffer]] (method: belongs_to) — *SetReadBuffer sets the size of the operating system's receive buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadDeadline]] (method: belongs_to) — *SetReadDeadline sets the deadline for future Read calls.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteBuffer]] (method: belongs_to) — *SetWriteBuffer sets the size of the operating system's transmit buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteDeadline]] (method: belongs_to) — *SetWriteDeadline sets the deadline for future Write calls.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: belongs_to) — *can never desynchronize the stream.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.peekFrameHeader]] (method: belongs_to) — *and returns io.ErrUnexpectedEOF.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.refreshReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.refreshWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.underlyingTCPConn]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket]] (struct: belongs_to) — *Write calls are serialized independently via writeMu for full-duplex I/O.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket]] (struct: defines_method) — *Write calls are serialized independently via writeMu for full-duplex I/O.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|IsDeliveryUnknown]] (function: belongs_to) — *IsDeliveryUnknown reports whether err represents a partial or uncertain transport write.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|MaxPayloadSize]] (constant: belongs_to) — *MaxPayloadSize defines the upper limit for incoming frames (default 64MB).*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocketWithReader]] (function: belongs_to) — *bufio.Reader and retain their raw *net.TCPConn for zero-copy writev(2) I/O.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: belongs_to) — *NewFramedTCPSocket wraps conn with a fresh bufio.Reader and applies idle timeout.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Error]] (method: belongs_to) — *Error returns a formatted diagnostic message including the partial wire byte count.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: belongs_to) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Unwrap]] (method: belongs_to) — *Unwrap exposes the underlying transport error for errors.Is / errors.As matching.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError]] (struct: belongs_to) — *left the process before the failure.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError]] (struct: defines_method) — *left the process before the failure.*
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (calls)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (calls)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (same_package)
- [[safe-socket/src/transports/heartbeat_test.go.md|heartbeat_test.go]] (calls)
- [[safe-socket/src/transports/heartbeat_test.go.md|heartbeat_test.go]] (same_package)
- [[safe-socket/src/transports/oom_test.go.md|oom_test.go]] (calls)
- [[safe-socket/src/transports/oom_test.go.md|oom_test.go]] (same_package)
- [[safe-socket/src/transports/shm_client.go.md|shm_client.go]] (calls)
- [[safe-socket/src/transports/shm_client.go.md|shm_client.go]] (same_package)
- [[safe-socket/src/transports/shm_ownership_test.go.md|shm_ownership_test.go]] (calls)
- [[safe-socket/src/transports/shm_ownership_test.go.md|shm_ownership_test.go]] (same_package)
- [[safe-socket/src/transports/shm_server.go.md|shm_server.go]] (calls)
- [[safe-socket/src/transports/shm_server.go.md|shm_server.go]] (same_package)
- [[safe-socket/src/transports/udp_client.go.md|udp_client.go]] (calls)
- [[safe-socket/src/transports/udp_client.go.md|udp_client.go]] (same_package)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (calls)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (same_package)
- [[safe-socket/src/transports/udp_server.go.md|udp_server.go]] (calls)
- [[safe-socket/src/transports/udp_server.go.md|udp_server.go]] (same_package)
- [[safe-socket/src/transports/zombie_test.go.md|zombie_test.go]] (calls)
- [[safe-socket/src/transports/zombie_test.go.md|zombie_test.go]] (same_package)
<!-- SYNC:END -->
