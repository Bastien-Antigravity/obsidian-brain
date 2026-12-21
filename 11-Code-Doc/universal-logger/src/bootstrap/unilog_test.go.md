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
- None detected

### 🔌 Consumers (Inbound)
- [[universal-logger/cmd/universal-logger/main.go.md|main.go]] (imports)
- [[universal-logger/src/bootstrap/unilog_test.go.md|TestInitWithLocalNotifier]] (function: belongs_to)
- [[universal-logger/src/bootstrap/unilog_test.go.md|TestInitWithoutLocalNotifier]] (function: belongs_to)
- [[universal-logger/src/bootstrap/unilog_test.go.md|setupIsolatedBootstrapConfig]] (function: belongs_to)
<!-- SYNC:END -->
