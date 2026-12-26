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
Automatically generated mirror for `safe-socket/src/transports/framed_tcp_server.go`.

> **Essential Process**:
> Implements server listener implementations for cleartext and TLS-secured framed TCP sockets.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Accept]] (method: calls) — *and upgrades remote or TLS peers to mTLS while permitting local plaintext peers.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: calls) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_client.go.md|defaultKeepAlivePeriod]] (function: calls)
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.RemoteAddr]] (method: calls) — *RemoteAddr returns the remote network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetDeadline]] (method: calls) — *SetDeadline sets the read and write deadlines associated with the connection.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetKeepAlive]] (method: calls) — *SetKeepAlive enables TCP keepalive with the specified period.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetNoDelay]] (method: calls) — *SetNoDelay controls Nagle's algorithm (true = disable Nagle, lower latency).*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadBuffer]] (method: calls) — *SetReadBuffer sets the size of the operating system's receive buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteBuffer]] (method: calls) — *SetWriteBuffer sets the size of the operating system's transmit buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls) — *NewFramedTCPSocket wraps conn with a fresh bufio.Reader and applies idle timeout.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_server.go.md|FramedTCPListener.Accept]] (method: defines_method) — *Accept waits for and returns the next connection to the listener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|FramedTCPListener.Addr]] (method: defines_method) — *Addr returns the listener's network address.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|FramedTCPListener.Close]] (method: defines_method) — *Close closes the listener.*
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|ExtractVerifiedCertIdentities]] (function: calls) — *service account identifiers (spiffe://.../sa/<service>/...) from the verified leaf peer cert.*
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/framed_tcp_server.go.md|FramedTCPListener.Accept]] (method: belongs_to) — *Accept waits for and returns the next connection to the listener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|FramedTCPListener.Addr]] (method: belongs_to) — *Addr returns the listener's network address.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|FramedTCPListener.Close]] (method: belongs_to) — *Close closes the listener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|FramedTCPListener]] (struct: belongs_to) — *FramedTCPListener implements interfaces.TransportListener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|FramedTCPListener]] (struct: defines_method) — *FramedTCPListener implements interfaces.TransportListener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|ListenTLSWithKeepAlive]] (function: belongs_to) — *ListenTLSWithKeepAlive creates a TLS-enabled FramedTCPListener with an explicit OS TCP keepalive period.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|ListenTLS]] (function: belongs_to) — *ListenTLS creates a new TLS-enabled FramedTCPListener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|ListenWithKeepAlive]] (function: belongs_to) — *ListenWithKeepAlive creates a FramedTCPListener with an explicit OS TCP keepalive period.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|Listen]] (function: belongs_to) — *Listen creates a new FramedTCPListener.*
<!-- SYNC:END -->
