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
Automatically generated mirror for `safe-socket/src/interfaces/socket.go`.

> **Essential Process**:
> Defines role-segregated ClientSocket and ServerSocket interfaces alongside the legacy unified Socket contract for high-level safe-socket operations.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[safe-socket/src/interfaces/socket.go.md|ClientSocket]] (interface: belongs_to) — *ClientSocket defines the role-segregated contract for client-side safe-socket connections.*
- [[safe-socket/src/interfaces/socket.go.md|ServerSocket]] (interface: belongs_to) — *ServerSocket defines the role-segregated contract for server-side safe-socket listeners.*
- [[safe-socket/src/interfaces/socket.go.md|SocketTypeClient]] (constant: belongs_to)
- [[safe-socket/src/interfaces/socket.go.md|SocketTypeServer]] (constant: belongs_to)
- [[safe-socket/src/interfaces/socket.go.md|SocketType]] (struct: belongs_to) — *SocketType defines the role of the socket (Client or Server).*
- [[safe-socket/src/interfaces/socket.go.md|Socket]] (interface: belongs_to) — *Retained for backward compatibility; prefer ClientSocket or ServerSocket for new code.*
<!-- SYNC:END -->
