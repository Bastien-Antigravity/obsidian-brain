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
Automatically generated mirror for `safe-socket/src/facade/socket_client.go`.

> **Essential Process**:
> Implements the interfaces.ClientSocket and interfaces.Socket contracts for client-side transport management, TLS/TCP/UDP/SHM setup, protocol handshakes, and thread-safe data sending and receiving.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.SetIdleTimeout]] (method: calls)
- [[safe-socket/src/facade/heartbeat_connection.go.md|WrapConnectionWithHeartbeat]] (function: calls) — *active heartbeat links in a configured HeartbeatConnection otherwise.*
- [[safe-socket/src/facade/heartbeat_connection.go.md|heartbeat_connection.go]] (same_package)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Accept]] (method: defines_method)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Close]] (method: defines_method)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Listen]] (method: defines_method)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Open]] (method: defines_method) — *tears down any late connection before returning.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.ReadMessageBounded]] (method: defines_method) — *ReadMessageBounded reads a complete frame bounded by maxBytes before allocation where supported.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.ReadMessage]] (method: defines_method) — *ReadMessage aliases Receive to satisfy interfaces.ClientSocket and mirror TransportConnection.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Read]] (method: defines_method) — *Read reads from the transport into the provided buffer (io.Reader compliance).*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Receive]] (method: defines_method) — *It returns the data read and any error encountered.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Send]] (method: defines_method) — *Send writes the raw data to the transport.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetDeadline]] (method: defines_method) — *SetDeadline sets the read and write deadlines associated with the connection.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetIdleTimeout]] (method: defines_method) — *idle timeout with heartbeats enabled, dynamically attaches HeartbeatConnection.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetLogger]] (method: defines_method) — *SetLogger binds a non-owning 11-level logger to this SocketClient.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetReadDeadline]] (method: defines_method) — *SetReadDeadline sets the deadline for future Read calls.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetWriteDeadline]] (method: defines_method) — *SetWriteDeadline sets the deadline for future Write calls.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Write]] (method: defines_method) — *Write implements the io.Writer interface in logger.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.openTransport]] (method: defines_method)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Close]] (method: calls) — *Close closes the underlying transport and atomically emits a disconnect event once if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessageBounded]] (method: calls) — *ReadMessageBounded reads a complete frame bounded by maxBytes where supported and records inbound metrics.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessage]] (method: calls) — *ReadMessage reads a complete frame from the underlying transport and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Read]] (method: calls) — *Read proxies stream reads and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Write]] (method: calls) — *Write proxies data to the underlying transport and atomically records outbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|WrapConnectionWithTelemetry]] (function: calls) — *If telemetry is enabled, it decorates conn with a TelemetryConnection.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetry_wrapper.go]] (same_package)
- [[safe-socket/src/interfaces/logger.go.md|EnsureSafeLogger]] (function: calls) — *EnsureSafeLogger returns a zero-allocation NoOpLogger singleton if l is nil.*
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveIsDocker]] (function: calls) — *otherwise falling back to IsDockerRuntime().*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveRuntimeConfig]] (function: calls) — *factory, SocketClient, and SocketServer.*
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Debug]] (method: calls)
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
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Initiate]] (method: calls) — *Initiate executes the handshake sequence or protocol logic (Client).*
- [[safe-socket/src/protocols/hello_protocol.go.md|NewHelloProtocol]] (function: calls)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (imports)
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_client.go.md|ConnectContextWithKeepAlive]] (function: calls) — *ConnectContextWithKeepAlive dials a cleartext FramedTCPSocket with explicit OS TCP keepalive.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|ConnectTLSContextWithKeepAlive]] (function: calls) — *ConnectTLSContextWithKeepAlive dials a TLS-wrapped FramedTCPSocket with explicit OS TCP keepalive.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetDeadline]] (method: calls) — *SetDeadline sets the read and write deadlines associated with the connection.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetReadDeadline]] (method: calls) — *SetReadDeadline sets the deadline for future Read calls.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.SetWriteDeadline]] (method: calls) — *SetWriteDeadline sets the deadline for future Write calls.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (imports)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (imports)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (imports)
- [[safe-socket/src/utils/machine_detector.go.md|GetMachineDetector]] (function: calls) — *GetMachineDetector returns the singleton MachineDetector instance.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.IsLocalAddress]] (method: calls) — *IsLocalAddress checks if an address ("IP:Port", "host:Port", or "IP") belongs to the local machine.*
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|FileExists]] (function: calls) — *FileExists reports whether path resolves to an existing regular (non-directory) file on disk.*
- [[safe-socket/src/utils/tls_resolver.go.md|ValidateTLSMode]] (function: calls) — *(empty defaults to "auto").*
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/socket_client.go.md|NewSocketClient]] (function: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Accept]] (method: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Close]] (method: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Listen]] (method: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Open]] (method: belongs_to) — *tears down any late connection before returning.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.ReadMessageBounded]] (method: belongs_to) — *ReadMessageBounded reads a complete frame bounded by maxBytes before allocation where supported.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.ReadMessage]] (method: belongs_to) — *ReadMessage aliases Receive to satisfy interfaces.ClientSocket and mirror TransportConnection.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Read]] (method: belongs_to) — *Read reads from the transport into the provided buffer (io.Reader compliance).*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Receive]] (method: belongs_to) — *It returns the data read and any error encountered.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Send]] (method: belongs_to) — *Send writes the raw data to the transport.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetDeadline]] (method: belongs_to) — *SetDeadline sets the read and write deadlines associated with the connection.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetIdleTimeout]] (method: belongs_to) — *idle timeout with heartbeats enabled, dynamically attaches HeartbeatConnection.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetLogger]] (method: belongs_to) — *SetLogger binds a non-owning 11-level logger to this SocketClient.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetReadDeadline]] (method: belongs_to) — *SetReadDeadline sets the deadline for future Read calls.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.SetWriteDeadline]] (method: belongs_to) — *SetWriteDeadline sets the deadline for future Write calls.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Write]] (method: belongs_to) — *Write implements the io.Writer interface in logger.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.openTransport]] (method: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient]] (struct: belongs_to) — *Server-side methods (Listen, Accept) will return errors.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient]] (struct: defines_method) — *Server-side methods (Listen, Accept) will return errors.*
- [[safe-socket/src/facade/socket_client.go.md|clientState]] (struct: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|containsHeartbeat]] (function: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|stateClosed]] (constant: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|stateClosing]] (constant: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|stateOpen]] (constant: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|stateOpening]] (constant: belongs_to)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (calls)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (same_package)
<!-- SYNC:END -->
