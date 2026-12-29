---
source: flexible-logger/src/engine/entry_dispatch.go
workspace: flexible-logger
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T11:28:52.632875
---

# Mirror: entry_dispatch.go

## 📝 Description
Automatically generated mirror for `flexible-logger/src/engine/entry_dispatch.go`.

> **Essential Process**:
> Handles LogEntry pool acquisition, caller stack introspection, lock-free sampling, zero-alloc 0-arg/"%s" message formatting, structured sink write error filtering, and warning/error/critical notifier dispatch for LogEngine.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine.dispatchEntry]] (method: defines_method)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine.getEntry]] (method: defines_method)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine.getProcessIDStr]] (method: defines_method)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine.logInternal]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.GetLevel]] (method: calls) — *GetLevel returns the current log level.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.getCallerSkip]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.getSamplingRate]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (same_package)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *for genuine internal operation failures (e.g., file I/O, rotation, flush, or close errors).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportTransientReconnectWarning]] (function: calls) — *starting after watchdog-agent), preventing unthrottled ERROR floods from burying root causes.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: calls)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Notify]] (method: calls)
- [[flexible-logger/src/notifier/remote_notifier.go.md|remote_notifier.go]] (imports)
- [[flexible-logger/src/sink/async.go.md|async.go]] (imports)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Write]] (method: calls)
- [[flexible-logger/src/sink/multi.go.md|multi.go]] (imports)
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine.dispatchEntry]] (method: belongs_to)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine.getEntry]] (method: belongs_to)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine.getProcessIDStr]] (method: belongs_to)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine.logInternal]] (method: belongs_to)
- [[flexible-logger/src/engine/entry_dispatch.go.md|LogEngine]] (struct: defines_method)
- [[flexible-logger/src/engine/entry_dispatch.go.md|formatLogMessage]] (function: belongs_to)
- [[flexible-logger/src/engine/entry_dispatch.go.md|isOnlyBufferFullErr]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (calls)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (same_package)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (imports)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
