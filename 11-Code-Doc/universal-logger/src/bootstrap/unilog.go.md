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
- [[universal-logger/src/config/config_handler.go.md|DistConfig.OnConfigUpdate]] (method: calls) — *OnConfigUpdate registers a callback for configuration updates.*
- [[universal-logger/src/config/config_handler.go.md|NewDistributedConfig]] (function: calls) — *NewDistributedConfig initializes a new configuration service.*
- [[universal-logger/src/config/config_handler.go.md|config_handler.go]] (imports)
- [[universal-logger/src/interfaces/models.go.md|models.go]] (imports)
- [[universal-logger/src/logger/logger_handler.go.md|NewUniLog]] (function: calls) — *NewUniLog initializes a new logger service from an existing logger instance.*
- [[universal-logger/src/logger/logger_handler_test.go.md|logger_handler_test.go]] (imports)
- [[universal-logger/src/logger/logger_handler_test.go.md|mockFlexLogger.SetLevel]] (method: calls)
- [[universal-logger/src/utils/levels.go.md|GetLogLevel]] (function: calls) — *GetLogLevel converts string to Level.*
- [[universal-logger/src/utils/notif_message.go.md|notif_message.go]] (imports)

### 🔌 Consumers (Inbound)
- [[universal-logger/cmd/universal-logger/main.go.md|main.go]] (calls)
- [[universal-logger/src/bootstrap/integration_test.go.md|integration_test.go]] (calls)
- [[universal-logger/src/bootstrap/integration_test.go.md|integration_test.go]] (same_package)
- [[universal-logger/src/bootstrap/resilience_test.go.md|resilience_test.go]] (calls)
- [[universal-logger/src/bootstrap/resilience_test.go.md|resilience_test.go]] (same_package)
- [[universal-logger/src/bootstrap/unilog.go.md|BootstrapOptions]] (struct: belongs_to) — *BootstrapOptions defines the configuration parameters for initializes the subsystems.*
- [[universal-logger/src/bootstrap/unilog.go.md|InitService]] (function: belongs_to) — *selecting the appropriate config and logger profiles automatically.*
- [[universal-logger/src/bootstrap/unilog.go.md|InitWithOptions]] (function: belongs_to) — *It supports dependency injection (ExistingConfig) and specialized metadata.*
- [[universal-logger/src/bootstrap/unilog.go.md|Init]] (function: belongs_to) — *existingConfig: OPTIONAL. If provided, the logger will use this configuration instance instead of creating a new one.*
- [[universal-logger/src/bootstrap/unilog_test.go.md|unilog_test.go]] (calls)
- [[universal-logger/src/bootstrap/unilog_test.go.md|unilog_test.go]] (same_package)
- [[universal-logger/src/cgo_bridge/initialize.go.md|initialize.go]] (calls)
<!-- SYNC:END -->
