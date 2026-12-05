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
> Provides a shared BaseProfile implementation of interfaces.SocketProfile so all transport-specific profile structs inherit unified metadata and getters without duplication.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/transport.go.md|transport.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetAddress]] (method: defines_method) — *GetAddress returns the network address (IP:Port or SHM file path).*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetConnectTimeout]] (method: defines_method) — *GetConnectTimeout returns the timeout for establishing the connection in milliseconds.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetName]] (method: defines_method) — *GetName returns the unique identity name for this profile.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetProtocol]] (method: defines_method) — *GetProtocol returns the startup protocol to execute.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetTransport]] (method: defines_method) — *GetTransport returns the type of transport to use.*

### 🔌 Consumers (Inbound)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetAddress]] (method: belongs_to) — *GetAddress returns the network address (IP:Port or SHM file path).*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetConnectTimeout]] (method: belongs_to) — *GetConnectTimeout returns the timeout for establishing the connection in milliseconds.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetName]] (method: belongs_to) — *GetName returns the unique identity name for this profile.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetProtocol]] (method: belongs_to) — *GetProtocol returns the startup protocol to execute.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetTransport]] (method: belongs_to) — *GetTransport returns the type of transport to use.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile]] (struct: belongs_to) — *BaseProfile implements interfaces.SocketProfile for all transport profiles.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile]] (struct: defines_method) — *BaseProfile implements interfaces.SocketProfile for all transport profiles.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
