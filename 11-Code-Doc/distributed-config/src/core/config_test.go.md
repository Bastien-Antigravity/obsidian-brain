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
Automatically generated mirror for `distributed-config/src/core/config_test.go`.

> **Essential Process**:
> Unit and concurrency tests validating atomic pointer swapping (RCU), lock-free read consistency, and capability resolution in the core Config struct.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.ValidateMandatoryServices]] (method: calls)
- [[distributed-config/src/core/config.go.md|Config.ApplyLocalDeleteWithOCC]] (method: calls) — *increments the local runtime revision under a single writeMu acquisition.*
- [[distributed-config/src/core/config.go.md|Config.ApplyLocalSetWithOCC]] (method: calls) — *the local runtime revision under a single writeMu acquisition (race-free standalone OCC).*
- [[distributed-config/src/core/config.go.md|Config.Delete]] (method: calls) — *If keys slice is empty, removes the entire section.*
- [[distributed-config/src/core/config.go.md|Config.GetRuntimeSnapshot]] (method: calls) — *GetRuntimeSnapshot returns a consistent detached snapshot of live sections, server epoch, and revision.*
- [[distributed-config/src/core/config.go.md|Config.GetVersion]] (method: calls) — *GetVersion returns the last applied configuration revision.*
- [[distributed-config/src/core/config.go.md|Config.Get]] (method: calls) — *Returns an empty string if not found.*
- [[distributed-config/src/core/config.go.md|Config.Lookup]] (method: calls) — *Checks live synchronized state first; for section "common", falls back to configured CommonConfig fields.*
- [[distributed-config/src/core/config.go.md|Config.PreviewSet]] (method: calls) — *structurally sharing untouched immutable sections. Supports "__DELETED__" sentinel values.*
- [[distributed-config/src/core/config.go.md|Config.ReplaceLive]] (method: calls) — *ReplaceLive atomically replaces the entire live configuration snapshot under writeMu.*
- [[distributed-config/src/core/config.go.md|Config.SetVersion]] (method: calls) — *SetVersion atomically updates the tracked configuration revision while preserving live sections and epoch.*
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: calls) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*
- [[distributed-config/src/core/config.go.md|NewConfigWithCapabilities]] (function: calls) — *NewConfigWithCapabilities constructs a default Config pre-populated with an immutable capabilities snapshot.*
- [[distributed-config/src/core/config.go.md|config.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/core/config_test.go.md|BenchmarkConfig_GetAddress_OwnAndPeer]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|BenchmarkConfig_GetVersion]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|BenchmarkConfig_Get]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|BenchmarkConfig_Lookup]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|BenchmarkConfig_SetDelta]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_ApplyLocalSetAndDeleteWithOCC_ConcurrentRace]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_Concurrency]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_ConcurrentWritersNoLostUpdates]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_DynamicCapabilityGetAddress]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_LegacyLiveConfigStoreCompatibility]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_LookupDistinguishesEmptyFromMissingAndDetachesPreview]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_ResolveCapabilityAndVersion]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_SetAndGet]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_ShadowPort]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_ShareConfig]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_SplitBindAndAdvertiseHostDiscovery]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_ValidateMandatoryServices]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestConfig_WildcardBindPreservedOverLiveConfig]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|TestNewDefaultConfig_EcosystemCoherenceAndCommonLookup]] (function: belongs_to)
- [[distributed-config/src/core/config_test.go.md|contenders]] (constant: belongs_to) — *exactly ONE goroutine must win and advance version to 2; the other 15 must receive ErrStaleUpdate.*
- [[distributed-config/src/core/config_test.go.md|iterations]] (constant: belongs_to)
- [[distributed-config/src/core/config_test.go.md|workers]] (constant: belongs_to)
- [[distributed-config/src/network/client.go.md|client.go]] (imports)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (imports)
<!-- SYNC:END -->
