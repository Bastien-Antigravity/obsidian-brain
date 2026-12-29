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
Automatically generated mirror for `flexible-logger/src/helpers/paths.go`.

> **Essential Process**:
> Config-first cross-platform log directory resolution and file path discovery. Delegates base-directory discovery to microservice-toolbox/go/pkg/utils. Boundary Failure Policy: Fail-Fast error when neither service name nor executable basename can be resolved, or when log directory creation fails.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.GetLocalString]] (method: calls) — *Returns an empty string if the key does not exist or is nil.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|accessors.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|args.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args_test.go.md|args_test.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader.go.md|loader.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader_test.go.md|loader_test.go]] (imports)
- [[microservice-toolbox/go/pkg/utils/helpers.go.md|GetBaseDir]] (function: calls) — *if running via 'go run'. It provides a stable anchor for logs and config files.*
- [[microservice-toolbox/go/pkg/utils/helpers.go.md|helpers.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/helpers/paths.go.md|GetLogPath]] (function: belongs_to) — *If name is empty, it derives the filename stem from the running executable.*
- [[flexible-logger/src/helpers/paths.go.md|ResolveLogPath]] (function: belongs_to) — *5. filepath.Join(microservice-toolbox/utils.GetBaseDir(), "logs")*
- [[flexible-logger/src/helpers/paths.go.md|resolveAppConfigLogDir]] (function: belongs_to)
- [[flexible-logger/src/helpers/paths.go.md|resolveEffectiveName]] (function: belongs_to)
- [[flexible-logger/src/helpers/paths.go.md|sanitizeServiceSegment]] (function: belongs_to)
- [[flexible-logger/src/helpers/paths_test.go.md|paths_test.go]] (calls)
- [[flexible-logger/src/helpers/paths_test.go.md|paths_test.go]] (same_package)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (calls)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (imports)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (calls)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (imports)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (calls)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (imports)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (imports)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (imports)
<!-- SYNC:END -->
