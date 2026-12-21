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
- [[universal-logger/src/bootstrap/unilog_test.go.md|unilog_test.go]] (imports)
- [[universal-logger/src/utils/levels.go.md|GetLogLevel]] (function: calls) — *GetLogLevel converts string to Level.*
- [[universal-logger/src/utils/notif_message.go.md|notif_message.go]] (imports)

### 🔌 Consumers (Inbound)
- [[universal-logger/cmd/universal-logger/main.go.md|main]] (function: belongs_to)
<!-- SYNC:END -->
