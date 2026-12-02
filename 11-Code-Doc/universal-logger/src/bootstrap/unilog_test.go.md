---
microservice: universal-logger
type: note
status: active
tags:
- '#service/universal-logger'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[universal-logger/src/bootstrap/unilog.go.md|Init]] (function: calls) — *existingConfig: OPTIONAL. If provided, the logger will use this configuration instance instead of creating a new one.*
- [[universal-logger/src/bootstrap/unilog.go.md|unilog.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[universal-logger/cmd/universal-logger/main.go.md|main.go]] (imports)
- [[universal-logger/src/bootstrap/integration_test.go.md|integration_test.go]] (calls)
- [[universal-logger/src/bootstrap/integration_test.go.md|integration_test.go]] (same_package)
- [[universal-logger/src/bootstrap/resilience_test.go.md|resilience_test.go]] (calls)
- [[universal-logger/src/bootstrap/resilience_test.go.md|resilience_test.go]] (same_package)
- [[universal-logger/src/bootstrap/unilog_test.go.md|TestInitWithLocalNotifier]] (function: belongs_to)
- [[universal-logger/src/bootstrap/unilog_test.go.md|TestInitWithoutLocalNotifier]] (function: belongs_to)
- [[universal-logger/src/bootstrap/unilog_test.go.md|setupIsolatedBootstrapConfig]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|initialize.go]] (imports)
<!-- SYNC:END -->
