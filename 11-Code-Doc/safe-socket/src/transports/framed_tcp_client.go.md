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
Automatically generated mirror for `safe-socket/src/transports/framed_tcp_client.go`.

> **Essential Process**:
> Implements client dialing functions for plain and TLS-secured framed TCP connections.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|IsDockerRuntime]] (function: calls) — *IsDockerRuntime detects containerized execution strictly from DOCKER_ENV=true.*
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetKeepAlive]] (method: calls) — *SetKeepAlive enables TCP keepalive with the specified period.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetNoDelay]] (method: calls) — *SetNoDelay controls Nagle's algorithm (true = disable Nagle, lower latency).*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadBuffer]] (method: calls) — *SetReadBuffer sets the size of the operating system's receive buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteBuffer]] (method: calls) — *SetWriteBuffer sets the size of the operating system's transmit buffer.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls) — *NewFramedTCPSocket wraps conn with a fresh bufio.Reader and applies idle timeout.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|ExtractVerifiedCertIdentities]] (function: calls) — *service account identifiers (spiffe://.../sa/<service>/...) from the verified leaf peer cert.*
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/framed_tcp_client.go.md|ConnectContextWithKeepAlive]] (function: belongs_to) — *ConnectContextWithKeepAlive dials a cleartext FramedTCPSocket with explicit OS TCP keepalive.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|ConnectContext]] (function: belongs_to) — *ConnectContext dials a cleartext FramedTCPSocket honoring ctx cancellation and timeout.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|ConnectTLSContextWithKeepAlive]] (function: belongs_to) — *ConnectTLSContextWithKeepAlive dials a TLS-wrapped FramedTCPSocket with explicit OS TCP keepalive.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|ConnectTLSContext]] (function: belongs_to) — *ConnectTLSContext dials a TLS-wrapped FramedTCPSocket honoring ctx cancellation and timeout.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|ConnectTLS]] (function: belongs_to) — *ConnectTLS dialer helper for TLS-wrapped FramedTCPSocket.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|Connect]] (function: belongs_to) — *Connect dialer helper for FramedTCPSocket.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|defaultKeepAlivePeriod]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_client.go.md|wrapTCP]] (function: belongs_to)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (calls)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (same_package)
<!-- SYNC:END -->
