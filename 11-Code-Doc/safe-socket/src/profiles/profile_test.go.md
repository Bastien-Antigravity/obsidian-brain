---
source: safe-socket/src/profiles/profile_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T18:18:09.434132+00:00
---

# Mirror: profile_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/profiles/profile_test.go`.

> **Essential Process**:
> Unit tests verifying the consolidated BaseProfile struct, zero-cost profile type aliases, and all TCP/TLS/AutoTLS/UDP/SHM profile constructors.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/interfaces/logger_test.go.md|logger_test.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetAddress]] (method: calls) — *to Name when constructed without an explicit Address (legacy SHM single-arg form).*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetConnectTimeout]] (method: calls) — *GetConnectTimeout returns the timeout for establishing the connection in milliseconds.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetName]] (method: calls) — *GetName returns the unique identity name for this profile.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetProtocol]] (method: calls) — *GetProtocol returns the startup protocol to execute.*
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetTransport]] (method: calls) — *GetTransport returns the type of transport to use.*
- [[safe-socket/src/profiles/base_profile.go.md|NewAutoHelloServerProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmHelloProfileWithIdentity]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmHelloProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmProfileWithIdentity]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewShmProfile]] (function: calls)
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
- [[safe-socket/src/profiles/base_profile.go.md|base_profile.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/profiles/profile_test.go.md|TestConsolidatedProfilesAndAliases]] (function: belongs_to)
- [[safe-socket/src/protocols/hello_protocol_test.go.md|hello_protocol_test.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
