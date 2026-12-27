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
Automatically generated mirror for `distributed-config/src/facade/config_facade.go`.

> **Essential Process**:
> Primary developer-facing Config facade wrapping core atomic data structures, active strategy lifecycle, network proto handlers, and live callback dispatching. Boundary Failure Policy: NewConfigE fails fast on strategy creation, profile load, or mandatory synchronization errors while permitting intentional offline cloud boot.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/cgo_bridge/config.go.md|Sync]] (function: calls) — *Sync is a Go-native wrapper for DistConf_Sync.*
- [[distributed-config/src/core/config.go.md|Config.Delete]] (method: calls) — *If keys slice is empty, removes the entire section.*
- [[distributed-config/src/core/config.go.md|Config.GetLogger]] (method: calls) — *GetLogger returns the active non-owning Logger lock-free without ever returning nil.*
- [[distributed-config/src/core/config.go.md|Config.GetRuntimeSnapshot]] (method: calls) — *GetRuntimeSnapshot returns a consistent detached snapshot of live sections, server epoch, and revision.*
- [[distributed-config/src/core/config.go.md|Config.GetVersion]] (method: calls) — *GetVersion returns the last applied configuration revision.*
- [[distributed-config/src/core/config.go.md|Config.SetLogger]] (method: calls) — *SetLogger atomically installs a non-owning canonical Logger for runtime and background goroutines.*
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: calls) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*
- [[distributed-config/src/core/config.go.md|WriteOutcome.String]] (method: calls) — *String returns the canonical string representation of WriteOutcome.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/facade/config_facade.go.md|Config.ApplyFileOverride]] (method: defines_method) — *to be managed by the calling AppConfig wrapper.*
- [[distributed-config/src/facade/config_facade.go.md|Config.Close]] (method: defines_method) — *Close shuts down any active resources associated with the configuration strategy.*
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKey]] (method: defines_method) — *DeleteKey removes a single key from a section.*
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeysWithOCC]] (method: defines_method) — *Returns ErrVersionConflict if expectedVersion does not match server version.*
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeysWithOutcome]] (method: defines_method) — *DeleteKeysWithOutcome removes specified section keys with OCC and returns an explicit WriteOutcome.*
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeys]] (method: defines_method) — *DeleteKeys removes specified section keys from live configuration and syncs to server.*
- [[distributed-config/src/facade/config_facade.go.md|Config.GetVersion]] (method: defines_method) — *GetVersion returns the last seen server configuration version lock-free.*
- [[distributed-config/src/facade/config_facade.go.md|Config.OnLiveConfUpdate]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.OnRegistryUpdate]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.Reload]] (method: defines_method) — *Reload manually re-triggers the configuration loading from its primary source (e.g., file).*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetLocalOnly]] (method: defines_method) — *claiming distributed persistence to config-server.*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetSingle]] (method: defines_method) — *SetSingle is a helper for updating a single configuration value.*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetWithOCC]] (method: defines_method) — *Returns ErrVersionConflict if expectedVersion does not match server version.*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetWithOutcome]] (method: defines_method) — *SetWithOutcome updates configuration with OCC and returns an explicit WriteOutcome.*
- [[distributed-config/src/facade/config_facade.go.md|Config.Set]] (method: defines_method) — *Set overrides core.Config.Set to trigger local callbacks and global synchronization.*
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfigWithOCC]] (method: defines_method) — *ShareConfigWithOCC converts payload and updates configuration with optimistic concurrency control.*
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfig]] (method: defines_method) — *according to the current strategy (e.g., pushed to Config Server in Production).*
- [[distributed-config/src/facade/config_facade.go.md|Config.Sync]] (method: defines_method) — *Sync manually triggers a refresh from the underlying strategy (e.g. Config Server).*
- [[distributed-config/src/facade/config_facade.go.md|Config.dispatchLiveUpdate]] (method: defines_method) — *so external observers cannot mutate internal RCU snapshot maps.*
- [[distributed-config/src/facade/config_facade.go.md|Config.liveUpdateCallback]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.Close]] (method: calls) — *Close cancels pending requests, closes the active socket, and awaits reader/supervisor exit.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeys]] (method: calls) — *DeleteKeys sends a deletion request for specific section keys to the server and waits for ACK.*
- [[distributed-config/src/network/client.go.md|client.go]] (imports)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: calls) — *GetLastSeenVersion returns the last seen server revision lock-free via atomic load.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnLiveConfUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnRegistryUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Info]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (imports)
- [[distributed-config/src/network/request_router.go.md|request_router.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/distributed_config.go.md|distributed_config.go]] (calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.ApplyFileOverride]] (method: belongs_to) — *to be managed by the calling AppConfig wrapper.*
- [[distributed-config/src/facade/config_facade.go.md|Config.Close]] (method: belongs_to) — *Close shuts down any active resources associated with the configuration strategy.*
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKey]] (method: belongs_to) — *DeleteKey removes a single key from a section.*
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeysWithOCC]] (method: belongs_to) — *Returns ErrVersionConflict if expectedVersion does not match server version.*
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeysWithOutcome]] (method: belongs_to) — *DeleteKeysWithOutcome removes specified section keys with OCC and returns an explicit WriteOutcome.*
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeys]] (method: belongs_to) — *DeleteKeys removes specified section keys from live configuration and syncs to server.*
- [[distributed-config/src/facade/config_facade.go.md|Config.GetVersion]] (method: belongs_to) — *GetVersion returns the last seen server configuration version lock-free.*
- [[distributed-config/src/facade/config_facade.go.md|Config.OnLiveConfUpdate]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.OnRegistryUpdate]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.Reload]] (method: belongs_to) — *Reload manually re-triggers the configuration loading from its primary source (e.g., file).*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetLocalOnly]] (method: belongs_to) — *claiming distributed persistence to config-server.*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetSingle]] (method: belongs_to) — *SetSingle is a helper for updating a single configuration value.*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetWithOCC]] (method: belongs_to) — *Returns ErrVersionConflict if expectedVersion does not match server version.*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetWithOutcome]] (method: belongs_to) — *SetWithOutcome updates configuration with OCC and returns an explicit WriteOutcome.*
- [[distributed-config/src/facade/config_facade.go.md|Config.Set]] (method: belongs_to) — *Set overrides core.Config.Set to trigger local callbacks and global synchronization.*
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfigWithOCC]] (method: belongs_to) — *ShareConfigWithOCC converts payload and updates configuration with optimistic concurrency control.*
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfig]] (method: belongs_to) — *according to the current strategy (e.g., pushed to Config Server in Production).*
- [[distributed-config/src/facade/config_facade.go.md|Config.Sync]] (method: belongs_to) — *Sync manually triggers a refresh from the underlying strategy (e.g. Config Server).*
- [[distributed-config/src/facade/config_facade.go.md|Config.dispatchLiveUpdate]] (method: belongs_to) — *so external observers cannot mutate internal RCU snapshot maps.*
- [[distributed-config/src/facade/config_facade.go.md|Config.liveUpdateCallback]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config]] (struct: belongs_to) — *Config is the primary developer-facing configuration facade.*
- [[distributed-config/src/facade/config_facade.go.md|Config]] (struct: defines_method) — *Config is the primary developer-facing configuration facade.*
- [[distributed-config/src/facade/config_facade.go.md|NewConfigEWithLogger]] (function: belongs_to) — *from the very first cold-path checkpoint and fails fast on any startup error.*
- [[distributed-config/src/facade/config_facade.go.md|NewConfigE]] (function: belongs_to) — *Intentional offline cloud boot remains permitted when CloudStrategy.Load succeeds with a valid seed.*
- [[distributed-config/src/facade/config_facade.go.md|NewConfig]] (function: belongs_to) — *Deprecated: prefer NewConfigE to handle cold-path initialization failures explicitly.*
- [[distributed-config/src/facade/config_facade_test.go.md|config_facade_test.go]] (calls)
- [[distributed-config/src/facade/config_facade_test.go.md|config_facade_test.go]] (same_package)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (calls)
<!-- SYNC:END -->
