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
Automatically generated mirror for `safe-socket/src/profiles/tls_profile.go`.

> **Essential Process**:
> Defines TLS socket profiles for encrypted client and server stream transports, securing network communication across untrusted network boundaries.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/transport.go.md|transport.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (calls)
- [[safe-socket/src/profiles/tls_profile.go.md|NewTlsClientProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/tls_profile.go.md|NewTlsHelloClientProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/tls_profile.go.md|NewTlsHelloServerProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/tls_profile.go.md|NewTlsServerProfile]] (function: belongs_to)
- [[safe-socket/src/profiles/tls_profile.go.md|TlsClientProfile]] (struct: belongs_to)
- [[safe-socket/src/profiles/tls_profile.go.md|TlsHelloClientProfile]] (struct: belongs_to)
- [[safe-socket/src/profiles/tls_profile.go.md|TlsHelloServerProfile]] (struct: belongs_to)
- [[safe-socket/src/profiles/tls_profile.go.md|TlsServerProfile]] (struct: belongs_to)
<!-- SYNC:END -->
