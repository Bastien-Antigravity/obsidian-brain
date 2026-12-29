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

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalCritical]] (function: calls) — *when a critical subsystem (such as both primary and emergency audit logs) cannot continue.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *for genuine internal operation failures (e.g., file I/O, rotation, flush, or close errors).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalWarning]] (function: calls) — *or non-audit sink fallback).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportTransientReconnectWarning]] (function: calls) — *starting after watchdog-agent), preventing unthrottled ERROR floods from burying root causes.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (same_package)
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: calls)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/error_handler/error_handler_test.go.md|TestReportInternalError_WritesToStderr]] (function: belongs_to)
- [[flexible-logger/src/error_handler/error_handler_test.go.md|TestReportInternalWarningAndCritical_CanonicalLevelsAndMetadata]] (function: belongs_to)
- [[flexible-logger/src/error_handler/error_handler_test.go.md|TestReportTransientReconnectWarning_ThrottlesBurstsAndEmitsWarningLevel]] (function: belongs_to)
<!-- SYNC:END -->
