---
microservice: flexible-logger
type: note
status: active
tags:
- '#service/flexible-logger'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `flexible-logger/src/error_handler/fallback_logger.go`.

> **Essential Process**:
> Isolated diagnostic fallback logger preventing infinite recursion when logger infrastructure fails. Emits canonical 8-column TextSerializer entries directly to os.Stderr across WARNING (recoverable), ERROR (operation failed), and CRITICAL (fatal/unrecoverable fallback) levels with cached host/PID metadata. Boundary Failure Policy: Direct os.Stderr write; raw RFC3339 fallback if serialization fails; never panics or calls os.Exit.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: calls)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[microservice-toolbox/go/pkg/utils/helpers.go.md|GetHostname]] (function: calls) — *GetHostname returns the OS system hostname, or empty string on error (zero silent fallback).*
- [[microservice-toolbox/go/pkg/utils/helpers.go.md|helpers.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (calls)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (calls)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (imports)
- [[flexible-logger/src/error_handler/error_handler_test.go.md|error_handler_test.go]] (calls)
- [[flexible-logger/src/error_handler/error_handler_test.go.md|error_handler_test.go]] (same_package)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalCritical]] (function: belongs_to) — *when a critical subsystem (such as both primary and emergency audit logs) cannot continue.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: belongs_to) — *for genuine internal operation failures (e.g., file I/O, rotation, flush, or close errors).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalWarning]] (function: belongs_to) — *or non-audit sink fallback).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportTransientReconnectWarning]] (function: belongs_to) — *starting after watchdog-agent), preventing unthrottled ERROR floods from burying root causes.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|emitDiagnostic]] (function: belongs_to)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|reconnectThrottleState]] (struct: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|remote_notifier.go]] (calls)
- [[flexible-logger/src/notifier/remote_notifier.go.md|remote_notifier.go]] (imports)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (calls)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (imports)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (calls)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (calls)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (imports)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (imports)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (imports)
- [[flexible-logger/src/sink/async.go.md|async.go]] (calls)
- [[flexible-logger/src/sink/async.go.md|async.go]] (imports)
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (calls)
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (imports)
<!-- SYNC:END -->
