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
Automatically generated mirror for `distributed-config/src/loader/env_loader.go`.

> **Essential Process**:
> Environment variable extractor populating CommonConfig parameters from system environment variables (e.g., NAME, RESET, PUBLIC_KEY).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|config.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/loader/env_loader.go.md|LoadCommonFromEnv]] (function: belongs_to)
- [[distributed-config/src/loader/env_loader.go.md|setCapabilityEnv]] (function: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (calls)
- [[distributed-config/src/strategies/standalone.go.md|standalone.go]] (calls)
<!-- SYNC:END -->
