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
- [[universal-logger/src/cgo_bridge/initialize.go.md|acquireSession]] (function: calls)
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease.release]] (method: calls)
- [[universal-logger/src/cgo_bridge/initialize.go.md|initialize.go]] (same_package)
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.AddMetadata]] (method: calls) — *AddMetadata adds a single key-value pair to the logger's metadata.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Error]] (method: calls) — *Error logs a message at Error level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Flush]] (method: calls) — *Flush drains any buffered log entries to the underlying sink without closing the logger.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetLevel]] (method: calls) — *GetLevel returns the current log level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetLevel]] (method: calls) — *SetLevel sets the current log level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetMetadata]] (method: calls) — *SetMetadata replaces all existing metadata with the provided map.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Warning]] (method: calls) — *Warning logs a message at Warning level.*

### 🔌 Consumers (Inbound)
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_AddMetadata]] (function: belongs_to) — *export UniLog_AddMetadata*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_FlushEx]] (function: belongs_to) — *export UniLog_FlushEx*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_Flush]] (function: belongs_to) — *export UniLog_Flush*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_GetLevel]] (function: belongs_to) — *export UniLog_GetLevel*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_LogWithMetadata]] (function: belongs_to) — *export UniLog_LogWithMetadata*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_SetLevel]] (function: belongs_to) — *export UniLog_SetLevel*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_SetMetadata]] (function: belongs_to) — *export UniLog_SetMetadata*
<!-- SYNC:END -->
