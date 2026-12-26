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
Automatically generated mirror for `safe-socket/safe_socket.go`.

> **Essential Process**:
> Serves as the primary public entrypoint and package facade for safe-socket, exposing zero-boilerplate socket creation and peer identity inspection helpers.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/factory/socket_factory.go.md|CreateClientWithConfig]] (function: calls) — *CreateClientWithConfig creates a role-segregated ClientSocket with explicit configuration.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateClient]] (function: calls) — *CreateClient creates a role-segregated ClientSocket using unified hybrid defaults.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateServerWithConfig]] (function: calls) — *CreateServerWithConfig creates a role-segregated ServerSocket with explicit configuration.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateServer]] (function: calls) — *CreateServer creates a role-segregated ServerSocket using unified hybrid defaults.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateWithConfig]] (function: calls) — *- autoConnect: if true, automatically calls Open() / Listen()*
- [[safe-socket/src/factory/socket_factory.go.md|Create]] (function: calls) — *An interfaces.Socket which can be used to Send/Receive (Client) or Accept (Server).*
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (imports)
- [[safe-socket/src/interfaces/logger.go.md|EnsureSafeLogger]] (function: calls) — *EnsureSafeLogger returns a zero-allocation NoOpLogger singleton if l is nil.*
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveHybridTimeouts]] (function: calls) — *profile/transport name, socket role ("client" or "server"), and deployment mode (isDocker).*
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/safe_socket.go.md|CreateClientWithConfig]] (function: belongs_to) — *CreateClientWithConfig creates a role-segregated ClientSocket with explicit configuration.*
- [[safe-socket/safe_socket.go.md|CreateClient]] (function: belongs_to) — *CreateClient creates a role-segregated ClientSocket using hybrid defaults.*
- [[safe-socket/safe_socket.go.md|CreateHybrid]] (function: belongs_to) — *deployment-mode-aware hybrid timeouts (0 on SHM; 10m/60s local TCP; 3m/30s Docker TCP).*
- [[safe-socket/safe_socket.go.md|CreateServerWithConfig]] (function: belongs_to) — *CreateServerWithConfig creates a role-segregated ServerSocket with explicit configuration.*
- [[safe-socket/safe_socket.go.md|CreateServer]] (function: belongs_to) — *CreateServer creates a role-segregated ServerSocket using hybrid defaults.*
- [[safe-socket/safe_socket.go.md|CreateWithConfig]] (function: belongs_to) — *Use this to set Deadlines or other advanced config options.*
- [[safe-socket/safe_socket.go.md|Create]] (function: belongs_to) — *- autoConnect: if true, immediately calls Open() / Listen()*
- [[safe-socket/safe_socket.go.md|DroppedTelemetryEvents]] (function: belongs_to) — *DroppedTelemetryEvents returns the count of dropped events due to buffer saturation.*
- [[safe-socket/safe_socket.go.md|EnsureSafeLogger]] (function: belongs_to) — *EnsureSafeLogger returns a zero-allocation NoOpLogger singleton if l is nil.*
- [[safe-socket/safe_socket.go.md|FlushTelemetry]] (function: belongs_to) — *FlushTelemetry waits for all queued telemetry events to be dispatched or timeout.*
- [[safe-socket/safe_socket.go.md|GetIdentity]] (function: belongs_to) — *It traverses through Heartbeat, Handshake, or Envelope wrappers to find the HelloMsg.*
- [[safe-socket/safe_socket.go.md|GetPeerVerification]] (function: belongs_to) — *from a potentially wrapped connection. UDP envelopes are always reported as PeerAuthClaimed.*
- [[safe-socket/safe_socket.go.md|IsDeliveryUnknown]] (function: belongs_to) — *IsDeliveryUnknown reports whether err indicates a partial/uncertain transport write unsafe to replay.*
- [[safe-socket/safe_socket.go.md|IsTelemetryEnabled]] (function: belongs_to) — *IsTelemetryEnabled atomically returns whether real-time connection tracking is active.*
- [[safe-socket/safe_socket.go.md|PeerAuthClaimed]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|PeerAuthNone]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|PeerAuthServiceAuthenticated]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|PeerAuthTLSVerified]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|ProcessedTelemetryEvents]] (function: belongs_to) — *ProcessedTelemetryEvents returns the count of telemetry events completed by the hook callback.*
- [[safe-socket/safe_socket.go.md|ResolveHybridTimeouts]] (function: belongs_to) — *ResolveHybridTimeouts returns the canonical (Deadline, HeartbeatInterval) pair for a transport & mode.*
- [[safe-socket/safe_socket.go.md|SetTelemetryEnabled]] (function: belongs_to) — *SetTelemetryEnabled atomically enables or disables real-time connection tracking across safe-socket.*
- [[safe-socket/safe_socket.go.md|SetTelemetryHook]] (function: belongs_to) — *SetTelemetryHook atomically registers or clears the non-blocking telemetry callback.*
- [[safe-socket/safe_socket.go.md|TelemetryEventAccept]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TelemetryEventConnect]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TelemetryEventDisconnect]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TelemetryEventRead]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TelemetryEventWrite]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TransportAutoTLS]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TransportFramedTCP]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TransportSHM]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TransportTLS]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|TransportUDP]] (constant: belongs_to)
- [[safe-socket/safe_socket.go.md|WrapConnectionWithTelemetry]] (function: belongs_to) — *or wraps it with TelemetryConnection if telemetry is enabled.*
<!-- SYNC:END -->
