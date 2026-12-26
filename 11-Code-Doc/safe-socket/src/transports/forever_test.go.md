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
Automatically generated mirror for `safe-socket/src/transports/forever_test.go`.

> **Essential Process**:
> Validates timeout parity and infinite (forever) timeout configurations across transports.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Accept]] (method: calls) — *and upgrades remote or TLS peers to mTLS while permitting local plaintext peers.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: calls) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.LocalAddr]] (method: calls) — *LocalAddr returns the local network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: calls) — *skips 0-length heartbeat frames, and closes the stream fail-closed on incomplete body reads.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetIdleTimeout]] (method: calls) — *SetIdleTimeout updates the internal idle timeout and refreshes current deadlines.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: calls) — *can never desynchronize the stream.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls) — *NewFramedTCPSocket wraps conn with a fresh bufio.Reader and applies idle timeout.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_server.go.md|Listen]] (function: calls) — *Listen creates a new FramedTCPListener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (same_package)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (same_package)
- [[safe-socket/src/transports/udp_connection.go.md|NewUdpSocket]] (function: calls)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/forever_test.go.md|TestForeverTimeoutParity]] (function: belongs_to)
<!-- SYNC:END -->
