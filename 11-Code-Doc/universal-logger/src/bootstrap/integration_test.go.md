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
- [[universal-logger/src/bootstrap/unilog.go.md|InitWithOptions]] (function: calls) — *It supports dependency injection (ExistingConfig) and specialized metadata.*
- [[universal-logger/src/bootstrap/unilog.go.md|Init]] (function: calls) — *existingConfig: OPTIONAL. If provided, the logger will use this configuration instance instead of creating a new one.*
- [[universal-logger/src/bootstrap/unilog.go.md|unilog.go]] (same_package)
- [[universal-logger/src/config/config_handler.go.md|DistConfig.SetConfig]] (method: calls) — *Subsystems monitoring updates via OnConfigUpdate will be notified.*
- [[universal-logger/src/config/config_handler.go.md|DistConfig.SubscribeConfigUpdate]] (method: calls) — *overwriting pre-existing or sibling listeners, returning an idempotent unsubscribe function.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Critical]] (method: calls) — *Critical logs a message at Critical level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Debug]] (method: calls) — *Debug logs a message at Debug level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Error]] (method: calls) — *Error logs a message at Error level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetLevel]] (method: calls) — *GetLevel returns the current log level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetNotifQueue]] (method: calls) — *If the notifier was not enabled during Init, this will return nil.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Info]] (method: calls) — *Info logs a message at Info level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.LogWithCaller]] (method: calls) — *LogWithCaller logs a message with explicit caller stack metadata.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetLocalNotifQueue]] (method: calls) — *It performs a type assertion to find the appropriate wrapper that supports this.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Stream]] (method: calls) — *Stream logs a message at Stream level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Warning]] (method: calls) — *Warning logs a message at Warning level.*

### 🔌 Consumers (Inbound)
- [[universal-logger/src/bootstrap/integration_test.go.md|TestConfigInjection]] (function: belongs_to)
- [[universal-logger/src/bootstrap/integration_test.go.md|TestConfigUpdateMultiplexingAndCloseHookUnsubscribe]] (function: belongs_to)
- [[universal-logger/src/bootstrap/integration_test.go.md|TestDynamicLogLevelFiltering_ConfigurationSync]] (function: belongs_to)
- [[universal-logger/src/bootstrap/integration_test.go.md|TestLocalNotification_LevelThresholdAndPayload]] (function: belongs_to)
- [[universal-logger/src/bootstrap/integration_test.go.md|TestLocalNotification_NonBlockingOnSaturation]] (function: belongs_to)
- [[universal-logger/src/bootstrap/integration_test.go.md|TestLogLevelSynchronization]] (function: belongs_to)
- [[universal-logger/src/bootstrap/integration_test.go.md|TestManualNotifierBinding]] (function: belongs_to)
- [[universal-logger/src/bootstrap/integration_test.go.md|TestMetadataInjection]] (function: belongs_to)
- [[universal-logger/src/cgo_bridge/lifecycle_test.go.md|lifecycle_test.go]] (imports)
<!-- SYNC:END -->
