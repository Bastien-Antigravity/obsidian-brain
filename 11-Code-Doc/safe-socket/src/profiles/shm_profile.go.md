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
Automatically generated mirror for `safe-socket/src/profiles/shm_profile.go`.

> **Essential Process**:
> Defines shared-memory (SHM) socket profiles for high-throughput, low-latency intra-node IPC communications, decoupling service identity from backing file paths.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/transport.go.md|transport.go]] (imports)
- [[safe-socket/src/profiles/shm_profile.go.md|ShmProfile.GetAddress]] (method: defines_method) — *GetAddress returns the backing SHM file path, falling back to Name if constructed directly without Address.*

### 🔌 Consumers (Inbound)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (calls)
- [[safe-socket/src/profiles/shm_profile.go.md|NewShmHelloProfileWithIdentity]] (function: belongs_to) — *NewShmHelloProfileWithIdentity creates a Hello-enabled SHM profile with distinct identity name and file path.*
- [[safe-socket/src/profiles/shm_profile.go.md|NewShmHelloProfile]] (function: belongs_to) — *NewShmHelloProfile creates a Hello-enabled SHM profile using path as both identity and file path.*
- [[safe-socket/src/profiles/shm_profile.go.md|NewShmProfileWithIdentity]] (function: belongs_to) — *NewShmProfileWithIdentity creates a raw SHM profile with distinct identity name and file path.*
- [[safe-socket/src/profiles/shm_profile.go.md|NewShmProfile]] (function: belongs_to) — *NewShmProfile creates a raw SHM profile using path as both identity and file path.*
- [[safe-socket/src/profiles/shm_profile.go.md|ShmProfile.GetAddress]] (method: belongs_to) — *GetAddress returns the backing SHM file path, falling back to Name if constructed directly without Address.*
- [[safe-socket/src/profiles/shm_profile.go.md|ShmProfile]] (struct: belongs_to) — *ShmProfile implements interfaces.SocketProfile for Shared Memory (SHM) IPC.*
- [[safe-socket/src/profiles/shm_profile.go.md|ShmProfile]] (struct: defines_method) — *ShmProfile implements interfaces.SocketProfile for Shared Memory (SHM) IPC.*
<!-- SYNC:END -->
