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
Automatically generated mirror for `safe-socket/src/factory/socket_factory.go`.

> **Essential Process**:
> Instantiates and composes Socket instances from profile definitions and runtime configs, automatically selecting optimal transports (SHM vs FramedTCP) and protocol decorators.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveHybridTimeouts]] (function: calls) — *profile/transport name, socket role ("client" or "server"), and deployment mode (isDocker).*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveIsDocker]] (function: calls) — *otherwise falling back to IsDockerRuntime().*
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetProtocol]] (method: calls) — *GetProtocol returns the startup protocol to execute.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetTransport]] (method: calls) — *GetTransport returns the type of transport to use.*
- [[safe-socket/src/profiles/base_profile.go.md|NewAutoHelloServerProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmHelloProfileWithIdentity]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmProfileWithIdentity]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpClientProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpHelloClientProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpHelloServerProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpServerProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTlsClientProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTlsHelloClientProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTlsHelloServerProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTlsServerProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewUdpHelloProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewUdpProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|base_profile.go]] (imports)
- [[safe-socket/src/utils/machine_detector.go.md|GetMachineDetector]] (function: calls) — *GetMachineDetector returns the singleton MachineDetector instance.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.IsLocalAddress]] (method: calls) — *IsLocalAddress checks if an address ("IP:Port", "host:Port", or "IP") belongs to the local machine.*
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|NormalizeTLSMode]] (function: calls) — *for parity with microservice-toolbox.*
- [[safe-socket/src/utils/tls_resolver.go.md|ValidateTLSMode]] (function: calls) — *(empty defaults to "auto").*
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (calls)
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (imports)
- [[safe-socket/src/factory/socket_factory.go.md|CreateClientWithConfig]] (function: belongs_to) — *CreateClientWithConfig creates a role-segregated ClientSocket with explicit configuration.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateClient]] (function: belongs_to) — *CreateClient creates a role-segregated ClientSocket using unified hybrid defaults.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateOpenSocket]] (function: belongs_to) — *CreateOpenSocket constructs a Socket based on the provided parameters and opens/listens it.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateServerWithConfig]] (function: belongs_to) — *CreateServerWithConfig creates a role-segregated ServerSocket with explicit configuration.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateServer]] (function: belongs_to) — *CreateServer creates a role-segregated ServerSocket using unified hybrid defaults.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateSocket]] (function: belongs_to) — *Useful for connection pools or when deferred connection is required.*
- [[safe-socket/src/factory/socket_factory.go.md|CreateWithConfig]] (function: belongs_to) — *- autoConnect: if true, automatically calls Open() / Listen()*
- [[safe-socket/src/factory/socket_factory.go.md|Create]] (function: belongs_to) — *An interfaces.Socket which can be used to Send/Receive (Client) or Accept (Server).*
- [[safe-socket/src/factory/socket_factory.go.md|DefaultHandshakeTimeout]] (constant: belongs_to) — *DefaultHandshakeTimeout is used for network transports (TCP/UDP)*
- [[safe-socket/src/factory/socket_factory.go.md|DefaultLocalHandshakeTimeout]] (constant: belongs_to) — *DefaultLocalHandshakeTimeout is used for loopback (127.0.0.1/localhost)*
- [[safe-socket/src/factory/socket_factory.go.md|DefaultShmHandshakeTimeout]] (constant: belongs_to) — *DefaultShmHandshakeTimeout is used for Shared Memory (SHM)*
- [[safe-socket/src/factory/socket_factory.go.md|createProfile]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory.go.md|parseSocketType]] (function: belongs_to)
- [[safe-socket/src/factory/socket_factory.go.md|prepareProfileAndConfig]] (function: belongs_to)
<!-- SYNC:END -->
