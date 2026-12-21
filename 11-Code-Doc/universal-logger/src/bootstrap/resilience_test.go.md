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
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer.GetLastMessage]] (method: defines_method)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer.Stop]] (method: defines_method)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer.acceptLoop]] (method: defines_method)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer.handleConnection]] (method: defines_method)
- [[universal-logger/src/bootstrap/unilog.go.md|InitWithOptions]] (function: calls) — *It supports dependency injection (ExistingConfig) and specialized metadata.*
- [[universal-logger/src/bootstrap/unilog.go.md|Init]] (function: calls) — *existingConfig: OPTIONAL. If provided, the logger will use this configuration instance instead of creating a new one.*
- [[universal-logger/src/bootstrap/unilog.go.md|unilog.go]] (same_package)
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Error]] (method: calls) — *Error logs a message at Error level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Info]] (method: calls) — *Info logs a message at Info level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Log]] (method: calls) — *Log logs a message at a specific level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Warning]] (method: calls) — *Warning logs a message at Warning level.*

### 🔌 Consumers (Inbound)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer.GetLastMessage]] (method: belongs_to)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer.Stop]] (method: belongs_to)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer.acceptLoop]] (method: belongs_to)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer.handleConnection]] (method: belongs_to)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer]] (struct: belongs_to)
- [[universal-logger/src/bootstrap/resilience_test.go.md|MockServer]] (struct: defines_method)
- [[universal-logger/src/bootstrap/resilience_test.go.md|NewMockServerOnPort]] (function: belongs_to) — *NewMockServerOnPort creates a MockServer bound to a specific port.*
- [[universal-logger/src/bootstrap/resilience_test.go.md|NewMockServer]] (function: belongs_to)
- [[universal-logger/src/bootstrap/resilience_test.go.md|TestFullEcosystemResilience]] (function: belongs_to)
- [[universal-logger/src/bootstrap/resilience_test.go.md|TestLibUnilogHeaderParity]] (function: belongs_to) — *the hardened lifecycle, allocator, config, and callback exports.*
- [[universal-logger/src/cgo_bridge/lifecycle_test.go.md|lifecycle_test.go]] (imports)
<!-- SYNC:END -->
