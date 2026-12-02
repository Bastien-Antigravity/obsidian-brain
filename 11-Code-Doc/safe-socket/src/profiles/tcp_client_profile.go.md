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
Automatically generated mirror for `safe-socket/src/profiles/tcp_client_profile.go`.

> **Essential Process**:
> Defines TCP client socket profiles for standard stream-oriented connections with or without application-level handshake protocols.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/transport.go.md|transport.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (calls)
- [[safe-socket/src/profiles/tcp_client_profile.go.md|NewTcpClientProfile]] (function: belongs_to) — *NewTcpClientProfile creates a new instance of a TCP profile without a protocol.*
- [[safe-socket/src/profiles/tcp_client_profile.go.md|NewTcpHelloClientProfile]] (function: belongs_to) — *NewTcpHelloClientProfile creates a new instance of a TCP profile with the Hello protocol.*
- [[safe-socket/src/profiles/tcp_client_profile.go.md|TcpClientProfile]] (struct: belongs_to) — *without any handshake protocol.*
- [[safe-socket/src/profiles/tcp_client_profile.go.md|TcpHelloClientProfile]] (struct: belongs_to) — *that performs a handshake protocol upon connection.*
<!-- SYNC:END -->
