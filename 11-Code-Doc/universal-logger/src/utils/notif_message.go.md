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
- [[universal-logger/src/interfaces/models.go.md|models.go]] (imports)

### 🔌 Consumers (Inbound)
- [[universal-logger/cmd/universal-logger/main.go.md|main.go]] (imports)
- [[universal-logger/src/logger/logger_handler_test.go.md|logger_handler_test.go]] (imports)
- [[universal-logger/src/utils/logger_utils_test.go.md|logger_utils_test.go]] (imports)
<!-- SYNC:END -->
