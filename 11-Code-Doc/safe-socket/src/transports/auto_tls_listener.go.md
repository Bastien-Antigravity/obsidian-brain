---
source: safe-socket/src/transports/auto_tls_listener.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-13T17:16:00.755049+00:00
---

# Mirror: auto_tls_listener.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/transports/auto_tls_listener.go`.

> **Essential Process**:
> Implements AutoTLSListener for dual-mode SafeSocket servers ("auto-hello") capable of accepting same-machine plaintext tcp-hello connections and remote mTLS tls-hello connections simultaneously on a single TCP port via 1-byte TLS ClientHello (0x16) wire peeking. Failure Policy: Fail-fast on invalid/missing required TLS certificates at bind time; reject non-local plaintext callers and invalid mTLS handshakes per-conn.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|IsDockerRuntime]] (function: calls) — *IsDockerRuntime detects containerized execution strictly from DOCKER_ENV=true.*
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Accept]] (method: defines_method) — *and upgrades remote or TLS peers to mTLS while permitting local plaintext peers.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: defines_method) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Close]] (method: defines_method) — *Close stops the underlying TCP listener.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.IsPlaintextDegraded]] (method: defines_method) — *plaintext degradation because TLS credentials were not provisioned in auto mode.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|peekedNetConn.Read]] (method: defines_method)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: calls) — *skips 0-length heartbeat frames, and closes the stream fail-closed on incomplete body reads.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.RemoteAddr]] (method: calls) — *RemoteAddr returns the remote network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetDeadline]] (method: calls) — *SetDeadline sets the read and write deadlines associated with the connection.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetKeepAlive]] (method: calls) — *SetKeepAlive enables TCP keepalive with the specified period.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetNoDelay]] (method: calls) — *SetNoDelay controls Nagle's algorithm (true = disable Nagle, lower latency).*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadBuffer]] (method: calls) — *SetReadBuffer sets the size of the operating system's receive buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadDeadline]] (method: calls) — *SetReadDeadline sets the deadline for future Read calls.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteBuffer]] (method: calls) — *SetWriteBuffer sets the size of the operating system's transmit buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocketWithReader]] (function: calls) — *bufio.Reader and retain their raw *net.TCPConn for zero-copy writev(2) I/O.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls) — *NewFramedTCPSocket wraps conn with a fresh bufio.Reader and applies idle timeout.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: calls) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/utils/machine_detector.go.md|GetMachineDetector]] (function: calls) — *GetMachineDetector returns the singleton MachineDetector instance.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.IsLocalAddress]] (method: calls) — *IsLocalAddress checks if an address ("IP:Port", "host:Port", or "IP") belongs to the local machine.*
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|ExtractVerifiedCertIdentities]] (function: calls) — *service account identifiers (spiffe://.../sa/<service>/...) from the verified leaf peer cert.*
- [[safe-socket/src/utils/tls_resolver.go.md|FileExists]] (function: calls) — *FileExists reports whether path resolves to an existing regular (non-directory) file on disk.*
- [[safe-socket/src/utils/tls_resolver.go.md|ValidateTLSMode]] (function: calls) — *(empty defaults to "auto").*
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Accept]] (method: belongs_to) — *and upgrades remote or TLS peers to mTLS while permitting local plaintext peers.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: belongs_to) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Close]] (method: belongs_to) — *Close stops the underlying TCP listener.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.IsPlaintextDegraded]] (method: belongs_to) — *plaintext degradation because TLS credentials were not provisioned in auto mode.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener]] (struct: belongs_to) — *AutoTLSListener implements interfaces.TransportListener for dual-mode local plaintext + remote mTLS sockets.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener]] (struct: defines_method) — *AutoTLSListener implements interfaces.TransportListener for dual-mode local plaintext + remote mTLS sockets.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|ListenAutoTLSWithKeepAlive]] (function: belongs_to) — *OS TCP keepalive period (e.g. 30s local, 15s Docker).*
- [[safe-socket/src/transports/auto_tls_listener.go.md|ListenAutoTLS]] (function: belongs_to) — *ListenAutoTLS binds a dual-mode SafeSocket TCP listener with cold-path TLS validation.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|applyRawTCPOptions]] (function: belongs_to)
- [[safe-socket/src/transports/auto_tls_listener.go.md|peekedNetConn.Read]] (method: belongs_to)
- [[safe-socket/src/transports/auto_tls_listener.go.md|peekedNetConn]] (struct: belongs_to)
- [[safe-socket/src/transports/auto_tls_listener.go.md|peekedNetConn]] (struct: defines_method)
- [[safe-socket/src/transports/auto_tls_listener.go.md|tlsRecordHandshakeByte]] (constant: belongs_to)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (calls)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
