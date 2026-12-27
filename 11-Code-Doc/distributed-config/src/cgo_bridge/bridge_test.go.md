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
- [[distributed-config/src/cgo_bridge/config.go.md|GetChecked]] (function: calls) — *GetChecked returns the configuration value alongside explicit handle validity and presence status.*
- [[distributed-config/src/cgo_bridge/config.go.md|Get]] (function: calls) — *Get is a Go-native wrapper for DistConf_Get, using string types for cross-package compatibility.*
- [[distributed-config/src/cgo_bridge/config.go.md|Set]] (function: calls) — *Set is a Go-native wrapper for DistConf_Set, using string types.*
- [[distributed-config/src/cgo_bridge/config.go.md|Sync]] (function: calls) — *Sync is a Go-native wrapper for DistConf_Sync.*
- [[distributed-config/src/cgo_bridge/config.go.md|config.go]] (same_package)
- [[distributed-config/src/cgo_bridge/networking.go.md|GetAddress]] (function: calls) — *GetAddress is a Go-native wrapper for DistConf_GetAddress.*
- [[distributed-config/src/cgo_bridge/networking.go.md|GetCapability]] (function: calls) — *Uses ResolveCapability directly so only a single JSON serialization pass runs across FFI.*
- [[distributed-config/src/cgo_bridge/networking.go.md|networking.go]] (same_package)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: calls)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|BenchmarkCGOBridge_GetCapability]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_ExpandedName]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_GetCheckedInvalidHandleAndKeyNotFound]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_GetSet]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_LiveCapabilityUpdate]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_LiveUpdate]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_ProfileAliasesAndApplyFileOverride]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|TestBridge_Sync]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|setupBridgeTempConfig]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|testInit]] (function: belongs_to)
<!-- SYNC:END -->
