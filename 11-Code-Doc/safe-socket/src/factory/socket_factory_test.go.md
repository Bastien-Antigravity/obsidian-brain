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
> Unit tests verifying factory configuration resolution and timeout handling.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Accept]] (method: calls)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Close]] (method: calls)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.ReadMessage]] (method: calls) — *ReadMessage aliases Receive to satisfy interfaces.ClientSocket and mirror TransportConnection.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Send]] (method: calls) — *Send writes the raw data to the transport.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Write]] (method: calls) — *Write implements the io.Writer interface in logger.*
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (imports)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.GetAddr]] (method: calls) — *GetAddr returns the listener's network address, if the server is listening.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateClient]] (function: calls) — *CreateClient creates a role-segregated ClientSocket using unified hybrid defaults.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateServer]] (function: calls) — *CreateServer creates a role-segregated ServerSocket using unified hybrid defaults.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateWithConfig]] (function: calls) — *- autoConnect: if true, automatically calls Open() / Listen()*
- [[safe-socket/src/factory/socket_factory.go.md|Create]] (function: calls) — *An interfaces.Socket which can be used to Send/Receive (Client) or Accept (Server).*
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (same_package)
- [[safe-socket/src/interfaces/transport.go.md|transport.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|IsDockerRuntime]] (function: calls) — *IsDockerRuntime detects containerized execution from DOCKER_ENV or CONTAINER environment markers.*
- [[safe-socket/src/models/hybrid_timeout.go.md|NewHybridSocketConfig]] (function: calls) — *NewHybridSocketConfig constructs a SocketConfig pre-populated with hybrid transport/mode timeouts.*
- [[safe-socket/src/models/hybrid_timeout_test.go.md|hybrid_timeout_test.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/cmd/test/deadline_test.go.md|deadline_test.go]] (imports)
- [[safe-socket/cmd/test/factory_test.go.md|factory_test.go]] (imports)
- [[safe-socket/cmd/test/heartbeat_audit_test.go.md|heartbeat_audit_test.go]] (imports)
- [[safe-socket/cmd/test/scenario_test.go.md|scenario_test.go]] (imports)
- [[safe-socket/cmd/test/stress_test.go.md|stress_test.go]] (imports)
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (imports)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestAutoHelloProfile_LocalVsRemote]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestRegression_IgnoreEnvOverrides]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestRoleSegregatedClientAndServer]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory_test.go.md|TestUnifiedHybridTimeoutAndInfiniteWait]] (function: belongs_to)
<!-- SYNC:END -->
