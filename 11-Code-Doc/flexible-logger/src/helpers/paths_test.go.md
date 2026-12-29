---
microservice: flexible-logger
type: note
status: active
tags:
- '#service/flexible-logger'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `flexible-logger/src/helpers/paths_test.go`.

> **Essential Process**:
> Unit tests validating config-first ResolveLogPath precedence, executable fallback derivation, segment sanitization, and directory creation.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/helpers/paths.go.md|GetLogPath]] (function: calls) — *If name is empty, it derives the filename stem from the running executable.*
- [[flexible-logger/src/helpers/paths.go.md|ResolveLogPath]] (function: calls) — *5. filepath.Join(microservice-toolbox/utils.GetBaseDir(), "logs")*
- [[flexible-logger/src/helpers/paths.go.md|paths.go]] (same_package)
- [[microservice-toolbox/go/pkg/config/accessors.go.md|accessors.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|args.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args_test.go.md|args_test.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader.go.md|loader.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader_test.go.md|loader_test.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/helpers/paths_test.go.md|TestGetLogPath_ExecutableFallback]] (function: belongs_to)
- [[flexible-logger/src/helpers/paths_test.go.md|TestResolveLogPath_ConfigFirstPrecedence]] (function: belongs_to)
<!-- SYNC:END -->
