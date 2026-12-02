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
Automatically generated mirror for `distributed-config/src/factory/config_factory.go`.

> **Essential Process**:
> Strategy factory instantiating the appropriate ConfigStrategy implementation based on profile aliases (standalone, test, staging, production).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/interfaces/config_strategy.go.md|config_strategy.go]] (imports)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/cgo_bridge/initialize.go.md|initialize.go]] (calls)
- [[distributed-config/src/cgo_bridge/initialize.go.md|initialize.go]] (imports)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (calls)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (imports)
- [[distributed-config/src/factory/config_factory.go.md|NewStrategy]] (function: belongs_to)
<!-- SYNC:END -->
