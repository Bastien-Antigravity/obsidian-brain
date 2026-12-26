---
source: safe-socket/src/profiles/base_profile.go
workspace: safe-socket
type: code-mirror
status: auto-generated
<<<<<<< HEAD
last_sync: 2026-12-02T18:15:10.860881
=======
last_sync: 2026-11-29T15:48:57.857934
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
---

# Mirror: base_profile.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/profiles/base_profile.go`.

> **Essential Process**:
> Provides the unified BaseProfile implementation of interfaces.SocketProfile alongside zero-cost compatibility type aliases and constructors for TCP, TLS, AutoTLS, UDP, and Shared Memory (SHM) transports.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetAddress]] (method: defines_method) — *to Name when constructed without an explicit Address (legacy SHM single-arg form).*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetConnectTimeout]] (method: defines_method) — *GetConnectTimeout returns the timeout for establishing the connection in milliseconds.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetName]] (method: defines_method) — *GetName returns the unique identity name for this profile.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetProtocol]] (method: defines_method) — *GetProtocol returns the startup protocol to execute.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetTransport]] (method: defines_method) — *GetTransport returns the type of transport to use.*

### 🔌 Consumers (Inbound)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (calls)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetAddress]] (method: belongs_to) — *to Name when constructed without an explicit Address (legacy SHM single-arg form).*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetConnectTimeout]] (method: belongs_to) — *GetConnectTimeout returns the timeout for establishing the connection in milliseconds.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetName]] (method: belongs_to) — *GetName returns the unique identity name for this profile.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetProtocol]] (method: belongs_to) — *GetProtocol returns the startup protocol to execute.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetTransport]] (method: belongs_to) — *GetTransport returns the type of transport to use.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile]] (struct: belongs_to) — *BaseProfile implements interfaces.SocketProfile for all transport profiles.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile]] (struct: defines_method) — *BaseProfile implements interfaces.SocketProfile for all transport profiles.*
- [[safe-socket/src/profiles/base_profile.go.md|NewAutoHelloServerProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewProfile]] (function: belongs_to) — *NewProfile constructs a BaseProfile for any transport and startup protocol combination.*
- [[safe-socket/src/profiles/base_profile.go.md|NewShmHelloProfileWithIdentity]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmHelloProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmProfileWithIdentity]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpClientProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpHelloClientProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpHelloServerProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpServerProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewTlsClientProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewTlsHelloClientProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewTlsHelloServerProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewTlsServerProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewUdpHelloProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/base_profile.go.md|NewUdpProfile]] (function: belongs_to)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (calls)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
