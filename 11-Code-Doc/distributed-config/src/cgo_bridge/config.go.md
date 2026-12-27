---
microservice: distributed-config
type: note
status: active
tags:
- '#service/distributed-config'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `distributed-config/src/cgo_bridge/config.go`.

> **Essential Process**:
> CGO configuration accessors (Get, Set, Sync, ApplyFileOverride) operating over lock-free reference-counted ConfigSession handles without holding global FacadeMu. Boundary Failure Policy: Rejects invalid or closing handles immediately with error.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|Config.Lookup]] (method: calls) — *Checks live synchronized state first; for section "common", falls back to configured CommonConfig fields.*
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: calls) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*

### 🔌 Consumers (Inbound)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|bridge_test.go]] (calls)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|bridge_test.go]] (same_package)
- [[distributed-config/src/cgo_bridge/config.go.md|ApplyFileOverride]] (function: belongs_to) — *ApplyFileOverride is a Go-native wrapper for DistConf_ApplyFileOverride.*
- [[distributed-config/src/cgo_bridge/config.go.md|GetChecked]] (function: belongs_to) — *GetChecked returns the configuration value alongside explicit handle validity and presence status.*
- [[distributed-config/src/cgo_bridge/config.go.md|Get]] (function: belongs_to) — *Get is a Go-native wrapper for DistConf_Get, using string types for cross-package compatibility.*
- [[distributed-config/src/cgo_bridge/config.go.md|Set]] (function: belongs_to) — *Set is a Go-native wrapper for DistConf_Set, using string types.*
- [[distributed-config/src/cgo_bridge/config.go.md|Sync]] (function: belongs_to) — *Sync is a Go-native wrapper for DistConf_Sync.*
- [[distributed-config/src/cgo_bridge/stress_test.go.md|stress_test.go]] (calls)
- [[distributed-config/src/cgo_bridge/stress_test.go.md|stress_test.go]] (same_package)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (calls)
<!-- SYNC:END -->
