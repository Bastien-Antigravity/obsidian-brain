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
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession.isStopping]] (method: calls)
- [[universal-logger/src/cgo_bridge/initialize.go.md|acquireSession]] (function: calls)
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease.release]] (method: calls)
- [[universal-logger/src/cgo_bridge/initialize.go.md|initialize.go]] (same_package)
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetNotifQueue]] (method: calls) — *If the notifier was not enabled during Init, this will return nil.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Warning]] (method: calls) — *Warning logs a message at Warning level.*

### 🔌 Consumers (Inbound)
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|UniLog_RegisterNotifCallbackEx]] (function: belongs_to) — *export UniLog_RegisterNotifCallbackEx*
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|UniLog_RegisterNotifCallback]] (function: belongs_to) — *export UniLog_RegisterNotifCallback*
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|internalNotificationPump]] (function: belongs_to) — *internalNotificationPump drains the Go channel and pumps messages to registered C callbacks.*
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniversalLogger.hpp]] (calls)
- [[universal-logger/unilog/python/unilog/facade.py.md|facade.py]] (calls)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (calls)
<!-- SYNC:END -->
