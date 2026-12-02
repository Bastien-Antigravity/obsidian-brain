---
microservice: config-server
type: note
status: active
tags:
- '#service/config-server'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `config-server/src/server/controller.go`.

> **Essential Process**:
> Implements the core.ConfigController interface on Server, providing atomic configuration accessors, mutators, dynamic listing, and health status reporting.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/core/controller.go.md|controller.go]] (imports)
- [[config-server/src/helpers/config_updates.go.md|RedactValue]] (function: calls) — *passwords, secrets, API keys) before writing audit or debug logs.*
- [[config-server/src/helpers/config_updates_test.go.md|config_updates_test.go]] (imports)
- [[config-server/src/server/controller.go.md|Server.BuildBaselineConfig]] (method: defines_method) — *underneath any overlay (store snapshot or persisted state).*
- [[config-server/src/server/controller.go.md|Server.DeleteConfig]] (method: defines_method) — *DeleteConfig deletes a configuration key atomically and broadcasts the change.*
- [[config-server/src/server/controller.go.md|Server.GetConfig]] (method: defines_method) — *GetConfig returns a specific configuration value from the dynamic store.*
- [[config-server/src/server/controller.go.md|Server.GetStatus]] (method: defines_method) — *GetStatus returns the health status, active client counts, and client names.*
- [[config-server/src/server/controller.go.md|Server.GetStoreVersion]] (method: defines_method) — *GetStoreVersion returns the current monotonic configuration version.*
- [[config-server/src/server/controller.go.md|Server.ListConfig]] (method: defines_method) — *ListConfig returns the full current configuration state, merging static base configurations with dynamic overrides.*
- [[config-server/src/server/controller.go.md|Server.PersistConfig]] (method: defines_method) — *PersistConfig commits the current store state synchronously to disk, returning any persistence failure.*
- [[config-server/src/server/controller.go.md|Server.SetConfigWithOCC]] (method: defines_method) — *SetConfigWithOCC updates a configuration value atomically with OCC verification, commits to persistence, and broadcasts.*
- [[config-server/src/server/controller.go.md|Server.SetConfig]] (method: defines_method) — *SetConfig updates a configuration value atomically and broadcasts the change.*
- [[config-server/src/server/server.go.md|Server.GetActiveClients]] (method: calls) — *GetActiveClients returns the current number of connected clients lock-free.*
- [[config-server/src/server/server.go.md|Server.GetClientNames]] (method: calls) — *GetClientNames returns the names of all currently connected clients lock-free in sorted order.*
- [[config-server/src/server/server.go.md|Server.SaveSync]] (method: calls) — *SaveSync immediately commits the current store state and version to disk synchronously, clearing dirty status.*
- [[config-server/src/server/server.go.md|Server.TriggerSave]] (method: calls) — *TriggerSave marks the state as dirty to trigger background persistence.*
- [[config-server/src/server/server.go.md|Server.broadcastConfigLocked]] (method: calls)
- [[config-server/src/server/server.go.md|Server.broadcastFullRefreshLocked]] (method: calls)
- [[config-server/src/server/server.go.md|server.go]] (same_package)
- [[config-server/src/server/server_test.go.md|mockLogger.Debug]] (method: calls)
- [[config-server/src/server/server_test.go.md|mockLogger.Info]] (method: calls)
- [[config-server/src/server/server_test.go.md|server_test.go]] (same_package)
- [[config-server/src/store/persistence.go.md|persistence.go]] (imports)
- [[config-server/src/store/store.go.md|DeepCopy]] (function: calls) — *Helper to deep copy the map (used for COW updates)*
- [[config-server/src/store/store.go.md|Store.Get]] (method: calls) — *Callers MUST treat the returned map as immutable.*
- [[config-server/src/store/store.go.md|Store.UpdateAtomicWithVersion]] (method: calls) — *and exact new version assigned to that commit.*
- [[config-server/src/store/store.go.md|Store.UpdateSectionWithVersion]] (method: calls) — *UpdateSectionWithVersion performs UpdateSection and returns the exact committed version.*

### 🔌 Consumers (Inbound)
- [[config-server/cmd/config-server/main.go.md|main.go]] (calls)
- [[config-server/cmd/config-server/main.go.md|main.go]] (imports)
- [[config-server/src/grpc_control/grpc_service.go.md|grpc_service.go]] (imports)
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (imports)
- [[config-server/src/server/controller.go.md|Server.BuildBaselineConfig]] (method: belongs_to) — *underneath any overlay (store snapshot or persisted state).*
- [[config-server/src/server/controller.go.md|Server.DeleteConfig]] (method: belongs_to) — *DeleteConfig deletes a configuration key atomically and broadcasts the change.*
- [[config-server/src/server/controller.go.md|Server.GetConfig]] (method: belongs_to) — *GetConfig returns a specific configuration value from the dynamic store.*
- [[config-server/src/server/controller.go.md|Server.GetStatus]] (method: belongs_to) — *GetStatus returns the health status, active client counts, and client names.*
- [[config-server/src/server/controller.go.md|Server.GetStoreVersion]] (method: belongs_to) — *GetStoreVersion returns the current monotonic configuration version.*
- [[config-server/src/server/controller.go.md|Server.ListConfig]] (method: belongs_to) — *ListConfig returns the full current configuration state, merging static base configurations with dynamic overrides.*
- [[config-server/src/server/controller.go.md|Server.PersistConfig]] (method: belongs_to) — *PersistConfig commits the current store state synchronously to disk, returning any persistence failure.*
- [[config-server/src/server/controller.go.md|Server.SetConfigWithOCC]] (method: belongs_to) — *SetConfigWithOCC updates a configuration value atomically with OCC verification, commits to persistence, and broadcasts.*
- [[config-server/src/server/controller.go.md|Server.SetConfig]] (method: belongs_to) — *SetConfig updates a configuration value atomically and broadcasts the change.*
- [[config-server/src/server/controller.go.md|Server]] (struct: defines_method) — *GetConfig returns a specific configuration value from the dynamic store.*
- [[config-server/src/server/controller.go.md|isWildcardBindIP]] (function: belongs_to)
- [[config-server/src/server/server.go.md|server.go]] (calls)
- [[config-server/src/server/server.go.md|server.go]] (same_package)
- [[config-server/src/server/server_test.go.md|server_test.go]] (calls)
- [[config-server/src/server/server_test.go.md|server_test.go]] (same_package)
<!-- SYNC:END -->
