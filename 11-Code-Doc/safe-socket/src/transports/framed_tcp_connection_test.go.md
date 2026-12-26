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
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Accept]] (method: calls) — *and upgrades remote or TLS peers to mTLS while permitting local plaintext peers.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: calls) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessageBounded]] (method: calls) — *allocating the payload buffer or consuming the 4-byte header.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessage]] (method: calls) — *Automatically skips 0-length heartbeat frames and fails closed on truncated bodies.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: calls) — *skips 0-length heartbeat frames, and closes the stream fail-closed on incomplete body reads.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetKeepAlive]] (method: calls) — *SetKeepAlive enables TCP keepalive with the specified period.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetNoDelay]] (method: calls) — *SetNoDelay controls Nagle's algorithm (true = disable Nagle, lower latency).*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadDeadline]] (method: calls) — *SetReadDeadline sets the deadline for future Read calls.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: calls) — *can never desynchronize the stream.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.underlyingTCPConn]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|IsDeliveryUnknown]] (function: calls) — *IsDeliveryUnknown reports whether err represents a partial or uncertain transport write.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls) — *NewFramedTCPSocket wraps conn with a fresh bufio.Reader and applies idle timeout.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: calls) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.Close]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.SetReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.SetWriteDeadline]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.Write]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn.Close]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn.SetReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn.SetWriteDeadline]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn.Write]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_server.go.md|Listen]] (function: calls) — *Listen creates a new FramedTCPListener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (same_package)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_ConcurrentReadAndReadMessageSerialization]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_ConsecutiveFrames]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_FragmentedHeaderAndPartialHeaderTimeoutRecovery]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_ShortBufferRecovery]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_TLSUnwrapAndCloseOnPartialWrite]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_TruncatedHeaderEOFAndPartialBodyClosesStream]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_WriteOutcomeClassification]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|TestFramedTCP_WriteRead_VaryingSizes]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.Close]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.SetReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.SetWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn.Write]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn]] (struct: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|failingWriteConn]] (struct: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|frameCount]] (constant: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|totalFrames]] (constant: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn.Close]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn.SetReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn.SetWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn.Write]] (method: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn]] (struct: belongs_to)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|zeroWriteConn]] (struct: defines_method)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
