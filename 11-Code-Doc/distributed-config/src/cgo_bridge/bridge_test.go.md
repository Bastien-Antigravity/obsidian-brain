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
Automatically generated mirror for `distributed-config/src/cgo_bridge/bridge_test.go`.

> **Essential Process**:
> Integration test suite verifying CGO bridge session lifecycle, handle allocation, value get/set, and callback triggers from Go tests.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/cgo_bridge/config.go.md|ApplyFileOverride]] (function: calls) — *ApplyFileOverride is a Go-native wrapper for DistConf_ApplyFileOverride.*
- [[distributed-config/src/cgo_bridge/config.go.md|Get]] (function: calls) — *Get is a Go-native wrapper for DistConf_Get, using string types for cross-package compatibility.*
- [[distributed-config/src/cgo_bridge/config.go.md|Set]] (function: calls) — *Set is a Go-native wrapper for DistConf_Set, using string types.*
- [[distributed-config/src/cgo_bridge/config.go.md|Sync]] (function: calls) — *Sync is a Go-native wrapper for DistConf_Sync.*
- [[distributed-config/src/cgo_bridge/config.go.md|config.go]] (same_package)
- [[distributed-config/src/cgo_bridge/initialize.go.md|Close]] (function: calls) — *Close is a Go-native wrapper for DistConf_Close.*
- [[distributed-config/src/cgo_bridge/initialize.go.md|New]] (function: calls) — *New is a Go-native wrapper for DistConf_New.*
- [[distributed-config/src/cgo_bridge/initialize.go.md|initialize.go]] (same_package)
- [[distributed-config/src/cgo_bridge/networking.go.md|GetAddress]] (function: calls) — *GetAddress is a Go-native wrapper for DistConf_GetAddress.*
- [[distributed-config/src/cgo_bridge/networking.go.md|GetCapability]] (function: calls) — *GetCapability is a Go-native wrapper for DistConf_GetCapability.*
- [[distributed-config/src/cgo_bridge/networking.go.md|networking.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_ExpandedName]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_GetSet]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_LiveCapabilityUpdate]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_LiveUpdate]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_ProfileAliasesAndApplyFileOverride]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_Sync]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|setupBridgeTempConfig]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|testInit]] (function: belongs_to)
<!-- SYNC:END -->
