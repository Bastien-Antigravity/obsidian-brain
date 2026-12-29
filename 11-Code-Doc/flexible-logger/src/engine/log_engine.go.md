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
Automatically generated mirror for `flexible-logger/src/engine/log_engine.go`.

> **Essential Process**:
> Core logging engine coordinating log entry acquisition, dynamic metadata sampling, filtering, and sink dispatch.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Close]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Critical]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Debug]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Error]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Flush]] (method: defines_method) — *Flush drains buffered entries through the underlying sink without closing the engine.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.GetLevel]] (method: defines_method) — *GetLevel returns the current log level.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Info]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.LogWithCaller]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Log]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Logon]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Logout]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Report]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Schedule]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetCallerSkip]] (method: defines_method) — *SetCallerSkip sets the number of stack frames to skip.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetLevel]] (method: defines_method) — *SetLevel sets the current log level.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetSamplingRate]] (method: defines_method) — *SetSamplingRate updates the non-critical log sampling rate atomically.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Stream]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Trade]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Warning]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.getCallerSkip]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.getSamplingRate]] (method: defines_method)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *for genuine internal operation failures (e.g., file I/O, rotation, flush, or close errors).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/models/level.go.md|Level]] (struct: calls) — *Level defines log levels*
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (calls)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (same_package)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Close]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Critical]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Debug]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Error]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Flush]] (method: belongs_to) — *Flush drains buffered entries through the underlying sink without closing the engine.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.GetLevel]] (method: belongs_to) — *GetLevel returns the current log level.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Info]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.LogWithCaller]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Log]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Logon]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Logout]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Report]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Schedule]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetCallerSkip]] (method: belongs_to) — *SetCallerSkip sets the number of stack frames to skip.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetLevel]] (method: belongs_to) — *SetLevel sets the current log level.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetSamplingRate]] (method: belongs_to) — *SetSamplingRate updates the non-critical log sampling rate atomically.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Stream]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Trade]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Warning]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.getCallerSkip]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.getSamplingRate]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine]] (struct: belongs_to) — *It orchestrates populating LogEntries and dispatching them to Sinks.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine]] (struct: defines_method) — *It orchestrates populating LogEntries and dispatching them to Sinks.*
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (calls)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (same_package)
- [[flexible-logger/src/notifier/notifier_test.go.md|notifier_test.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (calls)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (imports)
- [[flexible-logger/src/serializers/capn_serializer.go.md|capn_serializer.go]] (calls)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (calls)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (imports)
<!-- SYNC:END -->
