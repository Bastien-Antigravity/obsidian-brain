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
Automatically generated mirror for `safe-socket/src/facade/socket_server.go`.

> **Essential Process**:
> Implements the interfaces.ServerSocket and interfaces.Socket contracts for server-side lifecycle management, handling transport listening, connection tracking, handshakes, cryptographic identity binding, and graceful draining.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.SetIdleTimeout]] (method: calls)
- [[safe-socket/src/facade/heartbeat_connection.go.md|WrapConnectionWithHeartbeat]] (function: calls) — *active heartbeat links in a configured HeartbeatConnection otherwise.*
- [[safe-socket/src/facade/heartbeat_connection.go.md|heartbeat_connection.go]] (same_package)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Accept]] (method: calls)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (same_package)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Accept]] (method: defines_method) — *and performs the configured handshake and cryptographic identity binding.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Close]] (method: defines_method) — *Config.ShutdownTimeout (default 5s), force-closes any remaining streams, and marks server idle.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.GetAddr]] (method: defines_method) — *GetAddr returns the listener's network address, if the server is listening.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Listen]] (method: defines_method) — *Listen starts listening on the address specified by the profile.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Open]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Read]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Receive]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Send]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetDeadline]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetIdleTimeout]] (method: defines_method) — *SetIdleTimeout updates the internal idle timeout for newly accepted connections.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetLogger]] (method: defines_method) — *SetLogger binds a non-owning 11-level logger to this SocketServer.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetReadDeadline]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetWriteDeadline]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Write]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.Close]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.ReadMessageBounded]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.closeOuter]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.peerInfo]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.setOuter]] (method: defines_method)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.setPeerInfo]] (method: defines_method)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Close]] (method: calls) — *Close closes the underlying transport and atomically emits a disconnect event once if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessageBounded]] (method: calls) — *ReadMessageBounded reads a complete frame bounded by maxBytes where supported and records inbound metrics.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessage]] (method: calls) — *ReadMessage reads a complete frame from the underlying transport and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|WrapConnectionWithTelemetry]] (function: calls) — *If telemetry is enabled, it decorates conn with a TelemetryConnection.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetry_wrapper.go]] (same_package)
- [[safe-socket/src/interfaces/logger.go.md|EnsureSafeLogger]] (function: calls) — *EnsureSafeLogger returns a zero-allocation NoOpLogger singleton if l is nil.*
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveIsDocker]] (function: calls) — *otherwise falling back to IsDockerRuntime().*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveRuntimeConfig]] (function: calls) — *factory, SocketClient, and SocketServer.*
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Debug]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Error]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Info]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Logon]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Logout]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Warning]] (method: calls)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetAddress]] (method: calls) — *to Name when constructed without an explicit Address (legacy SHM single-arg form).*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetConnectTimeout]] (method: calls) — *GetConnectTimeout returns the timeout for establishing the connection in milliseconds.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetName]] (method: calls) — *GetName returns the unique identity name for this profile.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetProtocol]] (method: calls) — *GetProtocol returns the startup protocol to execute.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetTransport]] (method: calls) — *GetTransport returns the type of transport to use.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.WaitInitiation]] (method: calls) — *WaitInitiation waits for a HelloMsg from the client and unmarshals it.*
- [[safe-socket/src/protocols/hello_protocol.go.md|NewHelloProtocol]] (function: calls)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (imports)
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: calls) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.IsPlaintextDegraded]] (method: calls) — *plaintext degradation because TLS credentials were not provisioned in auto mode.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|ListenAutoTLSWithKeepAlive]] (function: calls) — *OS TCP keepalive period (e.g. 30s local, 15s Docker).*
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.RemoteAddr]] (method: calls) — *RemoteAddr returns the remote network address.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: calls) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_server.go.md|ListenTLSWithKeepAlive]] (function: calls) — *ListenTLSWithKeepAlive creates a TLS-enabled FramedTCPListener with an explicit OS TCP keepalive period.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|ListenWithKeepAlive]] (function: calls) — *ListenWithKeepAlive creates a FramedTCPListener with an explicit OS TCP keepalive period.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (imports)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (imports)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (imports)
- [[safe-socket/src/utils/machine_detector.go.md|GetMachineDetector]] (function: calls) — *GetMachineDetector returns the singleton MachineDetector instance.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.IsLocalAddress]] (method: calls) — *IsLocalAddress checks if an address ("IP:Port", "host:Port", or "IP") belongs to the local machine.*
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|MatchesVerifiedIdentity]] (function: calls) — *certificate identity after normalizing '-' and '_' separators.*
- [[safe-socket/src/utils/tls_resolver.go.md|NormalizeTLSMode]] (function: calls) — *for parity with microservice-toolbox.*
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/socket_server.go.md|NewSocketServer]] (function: belongs_to) — *NewSocketServer creates a new instance of SocketServer.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Accept]] (method: belongs_to) — *and performs the configured handshake and cryptographic identity binding.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Close]] (method: belongs_to) — *Config.ShutdownTimeout (default 5s), force-closes any remaining streams, and marks server idle.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.GetAddr]] (method: belongs_to) — *GetAddr returns the listener's network address, if the server is listening.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Listen]] (method: belongs_to) — *Listen starts listening on the address specified by the profile.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Open]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Read]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Receive]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Send]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetIdleTimeout]] (method: belongs_to) — *SetIdleTimeout updates the internal idle timeout for newly accepted connections.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetLogger]] (method: belongs_to) — *SetLogger binds a non-owning 11-level logger to this SocketServer.*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetReadDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.SetWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.Write]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer]] (struct: belongs_to) — *synchronized against ShutdownTimeout-bounded draining on Close().*
- [[safe-socket/src/facade/socket_server.go.md|SocketServer]] (struct: defines_method) — *synchronized against ShutdownTimeout-bounded draining on Close().*
- [[safe-socket/src/facade/socket_server.go.md|extractFramedTCPSocket]] (function: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|isSecurityAcceptError]] (function: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|serverClosing]] (constant: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|serverIdle]] (constant: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|serverListening]] (constant: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|serverState]] (struct: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.Close]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.ReadMessageBounded]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.closeOuter]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.peerInfo]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.setOuter]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection.setPeerInfo]] (method: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection]] (struct: belongs_to) — *trackingConnection wraps a TransportConnection to signal when it's closed.*
- [[safe-socket/src/facade/socket_server.go.md|trackingConnection]] (struct: defines_method) — *trackingConnection wraps a TransportConnection to signal when it's closed.*
<!-- SYNC:END -->
