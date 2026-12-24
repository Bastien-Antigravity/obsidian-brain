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
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession.closeAndWait]] (method: defines_method)
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession.isStopping]] (method: defines_method)
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession.release]] (method: defines_method)
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease.release]] (method: defines_method)
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease.retain]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[universal-logger/scripts/parity-audit.py.md|parity-audit.py]] (calls)
- [[universal-logger/src/cgo_bridge/config.go.md|config.go]] (calls)
- [[universal-logger/src/cgo_bridge/config.go.md|config.go]] (same_package)
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession.closeAndWait]] (method: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession.isStopping]] (method: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession.release]] (method: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession]] (struct: belongs_to) — *FacadeSession holds the state and lifecycle guards for a single library instantiation.*
- [[universal-logger/src/cgo_bridge/initialize.go.md|FacadeSession]] (struct: defines_method) — *FacadeSession holds the state and lifecycle guards for a single library instantiation.*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Close]] (function: belongs_to) — *export UniLog_Close*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_FreeString]] (function: belongs_to) — *export UniLog_FreeString*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_GetABIVersion]] (function: belongs_to) — *export UniLog_GetABIVersion*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Init]] (function: belongs_to) — *export UniLog_Init*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UnilogABIVersion]] (constant: belongs_to) — *rule, or canonical status/level constant changes.*
- [[universal-logger/src/cgo_bridge/initialize.go.md|acquireSession]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|closeSession]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease.release]] (method: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease.retain]] (method: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease]] (struct: belongs_to) — *child sessions keep the configuration alive even if the original owner closes first.*
- [[universal-logger/src/cgo_bridge/initialize.go.md|configLease]] (struct: defines_method) — *child sessions keep the configuration alive even if the original owner closes first.*
- [[universal-logger/src/cgo_bridge/initialize.go.md|init]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|main]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|newConfigLease]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|newFacadeSession]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|registerFacadeSession]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/initialize.go.md|sanitizeFFIString]] (function: belongs_to) — *sanitizeFFIString cleans C strings coming across the frontier.*
- [[universal-logger/src/cgo_bridge/initialize.go.md|sessionClosingBit]] (constant: belongs_to)
- [[universal-logger/src/cgo_bridge/lifecycle_test.go.md|lifecycle_test.go]] (calls)
- [[universal-logger/src/cgo_bridge/lifecycle_test.go.md|lifecycle_test.go]] (same_package)
- [[universal-logger/src/cgo_bridge/logger.go.md|logger.go]] (calls)
- [[universal-logger/src/cgo_bridge/logger.go.md|logger.go]] (same_package)
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|notif_callback.go]] (calls)
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|notif_callback.go]] (same_package)
- [[universal-logger/src/cgo_bridge/vba_message_pump.go.md|vba_message_pump.go]] (calls)
- [[universal-logger/src/cgo_bridge/vba_message_pump.go.md|vba_message_pump.go]] (same_package)
- [[universal-logger/src/cgo_bridge/vba_message_pump_stub.go.md|vba_message_pump_stub.go]] (calls)
- [[universal-logger/src/cgo_bridge/vba_message_pump_stub.go.md|vba_message_pump_stub.go]] (same_package)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniversalLogger.hpp]] (calls)
- [[universal-logger/unilog/python/test_unilog.py.md|test_unilog.py]] (calls)
- [[universal-logger/unilog/python/unilog/facade.py.md|facade.py]] (calls)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (calls)
<!-- SYNC:END -->
