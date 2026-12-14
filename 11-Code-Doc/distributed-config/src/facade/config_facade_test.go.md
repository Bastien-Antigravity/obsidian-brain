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
Automatically generated mirror for `distributed-config/src/facade/config_facade_test.go`.

> **Essential Process**:
> Unit test suite verifying facade initialization, multi-profile loading, and local callback execution upon SetSingle mutations.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/facade/config_facade.go.md|Config.Close]] (method: calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKey]] (method: calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeysWithOCC]] (method: calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeys]] (method: calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.GetVersion]] (method: calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.OnLiveConfUpdate]] (method: calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.SetSingle]] (method: calls)
- [[distributed-config/src/facade/config_facade.go.md|Config.SetWithOCC]] (method: calls) — *SetSingle is a helper for updating a single configuration value.*
- [[distributed-config/src/facade/config_facade.go.md|Config.ShareConfigWithOCC]] (method: calls)
- [[distributed-config/src/facade/config_facade.go.md|NewConfig]] (function: calls) — *Intentional offline cloud boot remains permitted when CloudStrategy.Load succeeds with a valid seed.*
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[distributed-config/distributed_config.go.md|distributed_config.go]] (imports)
- [[distributed-config/src/facade/config_facade_test.go.md|TestFacade_OCCAndDeletions]] (function: belongs_to)
- [[distributed-config/src/facade/config_facade_test.go.md|TestNewConfig]] (function: belongs_to)
- [[distributed-config/src/facade/config_facade_test.go.md|writeTempConfigFixture]] (function: belongs_to)
<!-- SYNC:END -->
