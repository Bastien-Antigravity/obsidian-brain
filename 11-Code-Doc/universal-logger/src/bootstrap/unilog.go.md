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
- [[universal-logger/src/config/config_handler.go.md|DistConfig.SubscribeConfigUpdate]] (method: calls) — *overwriting pre-existing or sibling listeners, returning an idempotent unsubscribe function.*
- [[universal-logger/src/config/config_handler.go.md|NewDistributedConfig]] (function: calls) — *NewDistributedConfig initializes a new configuration service.*
- [[universal-logger/src/config/config_handler.go.md|config_handler.go]] (imports)
- [[universal-logger/src/logger/logger_handler.go.md|NewUniLog]] (function: calls) — *NewUniLog initializes a new logger service from an existing logger instance.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.AddCloseHook]] (method: calls) — *AddCloseHook registers a teardown callback invoked once during Close().*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetLevel]] (method: calls) — *SetLevel sets the current log level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetLocalNotifQueue]] (method: calls) — *It performs a type assertion to find the appropriate wrapper that supports this.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetMetadata]] (method: calls) — *SetMetadata replaces all existing metadata with the provided map.*
- [[universal-logger/src/logger/logger_handler.go.md|logger_handler.go]] (imports)

### 🔌 Consumers (Inbound)
- [[universal-logger/src/bootstrap/unilog.go.md|BootstrapOptions]] (struct: belongs_to) — *BootstrapOptions defines the configuration parameters for initializes the subsystems.*
- [[universal-logger/src/bootstrap/unilog.go.md|InitService]] (function: belongs_to) — *selecting the appropriate config and logger profiles automatically.*
- [[universal-logger/src/bootstrap/unilog.go.md|InitWithOptions]] (function: belongs_to) — *It supports dependency injection (ExistingConfig) and specialized metadata.*
- [[universal-logger/src/bootstrap/unilog.go.md|Init]] (function: belongs_to) — *existingConfig: OPTIONAL. If provided, the logger will use this configuration instance instead of creating a new one.*
<!-- SYNC:END -->
