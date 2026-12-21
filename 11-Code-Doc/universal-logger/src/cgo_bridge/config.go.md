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
- [[universal-logger/src/config/config_handler.go.md|DistConfig.SetConfig]] (method: calls) — *Subsystems monitoring updates via OnConfigUpdate will be notified.*
- [[universal-logger/src/config/config_handler.go.md|DistConfig.SubscribeConfigUpdate]] (method: calls) — *overwriting pre-existing or sibling listeners, returning an idempotent unsubscribe function.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Error]] (method: calls) — *Error logs a message at Error level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Warning]] (method: calls) — *Warning logs a message at Warning level.*

### 🔌 Consumers (Inbound)
- [[universal-logger/scripts/parity-audit.py.md|parity-audit.py]] (calls)
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_GetInto]] (function: belongs_to) — *export UniLog_Config_GetInto*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_Get]] (function: belongs_to) — *export UniLog_Config_Get*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_Get_Safe]] (function: belongs_to) — *export UniLog_Config_Get_Safe*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_SetEx]] (function: belongs_to) — *export UniLog_Config_SetEx*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_Set]] (function: belongs_to) — *export UniLog_Config_Set*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_OnConfigUpdateEx]] (function: belongs_to) — *export UniLog_OnConfigUpdateEx*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_OnConfigUpdate]] (function: belongs_to) — *export UniLog_OnConfigUpdate*
- [[universal-logger/src/cgo_bridge/config.go.md|ensureConfigPumpLocked]] (function: belongs_to) — *serialized per-session dispatcher goroutine. Caller must hold session.mu.*
- [[universal-logger/src/cgo_bridge/config.go.md|internalConfigUpdatePump]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/vba_message_pump.go.md|vba_message_pump.go]] (calls)
- [[universal-logger/src/cgo_bridge/vba_message_pump.go.md|vba_message_pump.go]] (same_package)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniversalLogger.hpp]] (calls)
- [[universal-logger/unilog/python/unilog/facade.py.md|facade.py]] (calls)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (calls)
<!-- SYNC:END -->
