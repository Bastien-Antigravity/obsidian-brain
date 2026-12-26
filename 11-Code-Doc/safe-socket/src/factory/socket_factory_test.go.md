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
Automatically generated mirror for `safe-socket/src/factory/socket_factory_test.go`.

> **Essential Process**:
> Unit tests verifying factory configuration resolution, pure SocketConfig dynamism, TLSMode normalization, IsDocker overrides, and role-segregated facades.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/heartbeat_connection.go.md|heartbeat_connection.go]] (imports)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Accept]] (method: calls)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Send]] (method: calls) — *Send writes the raw data to the transport.*
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (imports)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.GetAddr]] (method: calls) — *GetAddr returns the listener's network address, if the server is listening.*
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (imports)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Close]] (method: calls) — *Close closes the underlying transport and atomically emits a disconnect event once if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessage]] (method: calls) — *ReadMessage reads a complete frame from the underlying transport and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Write]] (method: calls) — *Write proxies data to the underlying transport and atomically records outbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetry_wrapper.go]] (imports)
- [[safe-socket/src/factory/socket_factory.go.md|CreateClientWithConfig]] (function: calls) — *CreateClientWithConfig creates a role-segregated ClientSocket with explicit configuration.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateClient]] (function: calls) — *CreateClient creates a role-segregated ClientSocket using unified hybrid defaults.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateServerWithConfig]] (function: calls) — *CreateServerWithConfig creates a role-segregated ServerSocket with explicit configuration.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateServer]] (function: calls) — *CreateServer creates a role-segregated ServerSocket using unified hybrid defaults.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateWithConfig]] (function: calls) — *- autoConnect: if true, automatically calls Open() / Listen()*
- [[safe-socket/src/factory/socket_factory.go.md|Create]] (function: calls) — *An interfaces.Socket which can be used to Send/Receive (Client) or Accept (Server).*
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (same_package)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|IsDockerRuntime]] (function: calls) — *IsDockerRuntime detects containerized execution strictly from DOCKER_ENV=true.*
- [[safe-socket/src/models/hybrid_timeout.go.md|NewHybridSocketConfig]] (function: calls) — *NewHybridSocketConfig constructs a SocketConfig pre-populated with hybrid transport/mode timeouts.*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveHybridTimeouts]] (function: calls) — *profile/transport name, socket role ("client" or "server"), and deployment mode (isDocker).*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveRuntimeConfig]] (function: calls) — *factory, SocketClient, and SocketServer.*
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetConnectTimeout]] (method: calls) — *GetConnectTimeout returns the timeout for establishing the connection in milliseconds.*

### 🔌 Consumers (Inbound)
- [[safe-socket/cmd/test/factory_test.go.md|factory_test.go]] (imports)
- [[safe-socket/cmd/test/heartbeat_audit_test.go.md|heartbeat_audit_test.go]] (imports)
- [[safe-socket/cmd/test/scenario_test.go.md|scenario_test.go]] (imports)
- [[safe-socket/cmd/test/stress_test.go.md|stress_test.go]] (imports)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestAutoHelloProfile_LocalVsRemote]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestFactory_PureConfigTLSModeAndIsDockerOverride]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestRegression_IgnoreEnvOverrides]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestRoleSegregatedClientAndServer]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestUnifiedHybridTimeoutAndInfiniteWait]] (function: belongs_to)
<!-- SYNC:END -->
