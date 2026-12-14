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
- [[distributed-config/src/core/config.go.md|Config.Delete]] (method: calls)
- [[distributed-config/src/core/config.go.md|ParseSharePayload]] (function: calls) — *Supports map[string]map[string]string, map[string]string, and map[string]interface{}.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/core/defaults.go.md|NewDefaultConfig]] (function: calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.ApplyFileOverride]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.Close]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKey]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeysWithOCC]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeys]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.GetVersion]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.OnLiveConfUpdate]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.OnRegistryUpdate]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.Reload]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.SetSingle]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.SetWithOCC]] (method: defines_method) — *SetSingle is a helper for updating a single configuration value.*
- [[distributed-config/src/facade/config_facade.go.md|Config.Set]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfigWithOCC]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfig]] (method: defines_method)
- [[distributed-config/src/facade/config_facade.go.md|Config.Sync]] (method: defines_method)
- [[distributed-config/src/factory/config_factory.go.md|NewStrategy]] (function: calls)
- [[distributed-config/src/factory/config_factory.go.md|config_factory.go]] (imports)
- [[distributed-config/src/interfaces/config_strategy.go.md|config_strategy.go]] (imports)
- [[distributed-config/src/loader/loader.go.md|LoadYAML]] (function: calls) — *consistent string-typing (except for booleans) natively on the node tree.*
- [[distributed-config/src/loader/validator.go.md|validator.go]] (imports)
- [[distributed-config/src/network/backoff_test.go.md|backoff_test.go]] (imports)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnLiveConfUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnRegistryUpdate]] (method: calls)
- [[distributed-config/src/utils/logger.go.md|EnsureSafeLogger]] (function: calls) — *In strict mode (STRICT_LOGGER=true), it panics immediately.*
- [[distributed-config/src/utils/logger.go.md|logger.go]] (imports)
- [[distributed-config/src/utils/logger.go.md|noOpLogger.Error]] (method: calls)
- [[distributed-config/src/utils/logger.go.md|noOpLogger.Info]] (method: calls)

### 🔌 Consumers (Inbound)
- [[distributed-config/distributed_config.go.md|distributed_config.go]] (calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.ApplyFileOverride]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.Close]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKey]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeysWithOCC]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeys]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.GetVersion]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.OnLiveConfUpdate]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.OnRegistryUpdate]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.Reload]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.SetSingle]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.SetWithOCC]] (method: belongs_to) — *SetSingle is a helper for updating a single configuration value.*
- [[distributed-config/src/facade/config_facade.go.md|Config.Set]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfigWithOCC]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfig]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config.Sync]] (method: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|Config]] (struct: belongs_to) — *Config is the primary developer-facing configuration facade.*
- [[distributed-config/src/facade/config_facade.go.md|Config]] (struct: defines_method) — *Config is the primary developer-facing configuration facade.*
- [[distributed-config/src/facade/config_facade.go.md|NewConfig]] (function: belongs_to) — *Intentional offline cloud boot remains permitted when CloudStrategy.Load succeeds with a valid seed.*
- [[distributed-config/src/facade/config_facade_test.go.md|config_facade_test.go]] (calls)
- [[distributed-config/src/facade/config_facade_test.go.md|config_facade_test.go]] (same_package)
<!-- SYNC:END -->
