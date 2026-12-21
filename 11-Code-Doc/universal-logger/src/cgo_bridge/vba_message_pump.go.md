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
- [[universal-logger/src/cgo_bridge/config.go.md|config.go]] (same_package)
- [[universal-logger/src/cgo_bridge/config.go.md|ensureConfigPumpLocked]] (function: calls) — *serialized per-session dispatcher goroutine. Caller must hold session.mu.*
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession.isStopping]] (method: calls)
- [[universal-logger/src/cgo_bridge/initialize.go.md|acquireSession]] (function: calls)
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease.release]] (method: calls)
- [[universal-logger/src/cgo_bridge/initialize.go.md|initialize.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[universal-logger/src/cgo_bridge/vba_message_pump.go.md|UniLog_RegisterVBAWindow]] (function: belongs_to) — *export UniLog_RegisterVBAWindow*
- [[universal-logger/src/cgo_bridge/vba_message_pump.go.md|dispatchConfigurationUpdate]] (function: belongs_to) — *and/or registered standard/handle-aware FFI callbacks.*
<!-- SYNC:END -->
