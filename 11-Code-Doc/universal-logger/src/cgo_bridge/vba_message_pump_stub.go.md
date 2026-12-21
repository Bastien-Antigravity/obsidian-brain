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
- [[universal-logger/src/cgo_bridge/initialize.go.md|initialize.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[universal-logger/src/cgo_bridge/vba_message_pump_stub.go.md|UniLog_RegisterVBAWindow]] (function: belongs_to) — *export UniLog_RegisterVBAWindow*
- [[universal-logger/src/cgo_bridge/vba_message_pump_stub.go.md|dispatchConfigurationUpdate]] (function: belongs_to) — *to registered single-arg and handle-aware FFI callbacks.*
<!-- SYNC:END -->
