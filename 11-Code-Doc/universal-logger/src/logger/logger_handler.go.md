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
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.AddCloseHook]] (method: defines_method) — *AddCloseHook registers a teardown callback invoked once during Close().*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.AddMetadata]] (method: defines_method) — *AddMetadata adds a single key-value pair to the logger's metadata.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Close]] (method: defines_method) — *Close closes the underlying logger idempotently and unbinds local notification queues safely.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Critical]] (method: defines_method) — *Critical logs a message at Critical level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Debug]] (method: defines_method) — *Debug logs a message at Debug level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Error]] (method: defines_method) — *Error logs a message at Error level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Flush]] (method: defines_method) — *Flush drains any buffered log entries to the underlying sink without closing the logger.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetLevel]] (method: defines_method) — *GetLevel returns the current log level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetMetadata]] (method: defines_method) — *GetMetadata returns a thread-safe copy of the logger's metadata.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetNotifQueue]] (method: defines_method) — *If the notifier was not enabled during Init, this will return nil.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Info]] (method: defines_method) — *Info logs a message at Info level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.LogWithCaller]] (method: defines_method) — *LogWithCaller logs a message with explicit caller stack metadata.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Log]] (method: defines_method) — *Log logs a message at a specific level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Logon]] (method: defines_method) — *Logon logs a message at Logon level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Logout]] (method: defines_method) — *Logout logs a message at Logout level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Report]] (method: defines_method) — *Report logs a message at Report level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Schedule]] (method: defines_method) — *Schedule logs a message at Schedule level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetCallerSkip]] (method: defines_method) — *It automatically adds 2 to the provided skip value to account for UniLog facade layers.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetLevel]] (method: defines_method) — *SetLevel sets the current log level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetLocalNotifQueue]] (method: defines_method) — *It performs a type assertion to find the appropriate wrapper that supports this.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetMetadata]] (method: defines_method) — *SetMetadata replaces all existing metadata with the provided map.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Stream]] (method: defines_method) — *Stream logs a message at Stream level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Trade]] (method: defines_method) — *Trade logs a message at Trade level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Unwrap]] (method: defines_method) — *This is used by internal utilities for high-performance sink access.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Warning]] (method: defines_method) — *Warning logs a message at Warning level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.logInternal]] (method: defines_method)
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.updateMetaSnapshotLocked]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[universal-logger/src/bootstrap/integration_test.go.md|integration_test.go]] (calls)
- [[universal-logger/src/bootstrap/resilience_test.go.md|resilience_test.go]] (calls)
- [[universal-logger/src/bootstrap/unilog.go.md|unilog.go]] (calls)
- [[universal-logger/src/bootstrap/unilog.go.md|unilog.go]] (imports)
- [[universal-logger/src/cgo_bridge/config.go.md|config.go]] (calls)
- [[universal-logger/src/cgo_bridge/lifecycle_test.go.md|lifecycle_test.go]] (calls)
- [[universal-logger/src/cgo_bridge/logger.go.md|logger.go]] (calls)
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|notif_callback.go]] (calls)
- [[universal-logger/src/logger/logger_handler.go.md|NewUniLog]] (function: belongs_to) — *NewUniLog initializes a new logger service from an existing logger instance.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.AddCloseHook]] (method: belongs_to) — *AddCloseHook registers a teardown callback invoked once during Close().*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.AddMetadata]] (method: belongs_to) — *AddMetadata adds a single key-value pair to the logger's metadata.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Close]] (method: belongs_to) — *Close closes the underlying logger idempotently and unbinds local notification queues safely.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Critical]] (method: belongs_to) — *Critical logs a message at Critical level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Debug]] (method: belongs_to) — *Debug logs a message at Debug level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Error]] (method: belongs_to) — *Error logs a message at Error level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Flush]] (method: belongs_to) — *Flush drains any buffered log entries to the underlying sink without closing the logger.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetLevel]] (method: belongs_to) — *GetLevel returns the current log level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetMetadata]] (method: belongs_to) — *GetMetadata returns a thread-safe copy of the logger's metadata.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.GetNotifQueue]] (method: belongs_to) — *If the notifier was not enabled during Init, this will return nil.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Info]] (method: belongs_to) — *Info logs a message at Info level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.LogWithCaller]] (method: belongs_to) — *LogWithCaller logs a message with explicit caller stack metadata.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Log]] (method: belongs_to) — *Log logs a message at a specific level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Logon]] (method: belongs_to) — *Logon logs a message at Logon level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Logout]] (method: belongs_to) — *Logout logs a message at Logout level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Report]] (method: belongs_to) — *Report logs a message at Report level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Schedule]] (method: belongs_to) — *Schedule logs a message at Schedule level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetCallerSkip]] (method: belongs_to) — *It automatically adds 2 to the provided skip value to account for UniLog facade layers.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetLevel]] (method: belongs_to) — *SetLevel sets the current log level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetLocalNotifQueue]] (method: belongs_to) — *It performs a type assertion to find the appropriate wrapper that supports this.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.SetMetadata]] (method: belongs_to) — *SetMetadata replaces all existing metadata with the provided map.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Stream]] (method: belongs_to) — *Stream logs a message at Stream level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Trade]] (method: belongs_to) — *Trade logs a message at Trade level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Unwrap]] (method: belongs_to) — *This is used by internal utilities for high-performance sink access.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.Warning]] (method: belongs_to) — *Warning logs a message at Warning level.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.logInternal]] (method: belongs_to)
- [[universal-logger/src/logger/logger_handler.go.md|UniLog.updateMetaSnapshotLocked]] (method: belongs_to)
- [[universal-logger/src/logger/logger_handler.go.md|UniLog]] (struct: belongs_to) — *Close closes the underlying logger idempotently and unbinds local notification queues safely.*
- [[universal-logger/src/logger/logger_handler.go.md|UniLog]] (struct: defines_method) — *Close closes the underlying logger idempotently and unbinds local notification queues safely.*
- [[universal-logger/src/logger/logger_handler.go.md|flusher]] (interface: belongs_to)
- [[universal-logger/src/logger/logger_handler.go.md|metaSnapshot]] (struct: belongs_to)
<!-- SYNC:END -->
