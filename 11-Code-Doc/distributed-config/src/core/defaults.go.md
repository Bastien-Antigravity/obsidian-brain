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
Automatically generated mirror for `distributed-config/src/core/defaults.go`.

> **Essential Process**:
> Instantiates default in-memory configuration structures pre-populated with ecosystem-wide fallback ports, hosts, and capability definitions.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[distributed-config/src/core/config_test.go.md|config_test.go]] (calls)
- [[distributed-config/src/core/config_test.go.md|config_test.go]] (same_package)
- [[distributed-config/src/core/defaults.go.md|NewDefaultConfig]] (function: belongs_to)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (calls)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (calls)
<!-- SYNC:END -->
