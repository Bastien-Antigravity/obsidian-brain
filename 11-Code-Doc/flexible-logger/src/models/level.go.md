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
Automatically generated mirror for `flexible-logger/src/models/level.go`.

> **Essential Process**:
> Ecosystem log severity level enumeration and parsing routines (canonical 12-level Source of Truth: NOTSET=0 through CRITICAL=11).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (calls)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (calls)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (imports)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (calls)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/error_handler/error_handler_test.go.md|error_handler_test.go]] (calls)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (calls)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelCritical]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelDebug]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelError]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelInfo]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelLogon]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelLogout]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelNotSet]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelReport]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelSchedule]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelStream]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelTrade]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|LevelWarning]] (constant: belongs_to)
- [[flexible-logger/src/models/level.go.md|Level]] (struct: belongs_to) — *Level defines log levels*
- [[flexible-logger/src/models/level.go.md|Level]] (struct: defines_method) — *Level defines log levels*
- [[flexible-logger/src/models/level.go.md|ParseLevelStrict]] (function: belongs_to) — *ParseLevelStrict parses a canonical level token and returns an error for unknown values.*
- [[flexible-logger/src/models/level.go.md|ParseLevel]] (function: belongs_to) — *on unrecognized or NOTSET tokens.*
- [[flexible-logger/src/models/level_test.go.md|level_test.go]] (calls)
- [[flexible-logger/src/models/level_test.go.md|level_test.go]] (same_package)
- [[flexible-logger/src/notifier/remote_notifier.go.md|remote_notifier.go]] (imports)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (calls)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (imports)
- [[flexible-logger/src/serializers/capn_serializer.go.md|capn_serializer.go]] (imports)
- [[flexible-logger/src/serializers/serializer_test.go.md|serializer_test.go]] (calls)
- [[flexible-logger/src/serializers/serializer_test.go.md|serializer_test.go]] (imports)
- [[flexible-logger/src/serializers/text_serializer.go.md|text_serializer.go]] (calls)
- [[flexible-logger/src/serializers/text_serializer.go.md|text_serializer.go]] (imports)
- [[flexible-logger/src/sink/async.go.md|async.go]] (calls)
- [[flexible-logger/src/sink/async.go.md|async.go]] (imports)
- [[flexible-logger/src/sink/multi.go.md|multi.go]] (imports)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (calls)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (imports)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (calls)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (imports)
<!-- SYNC:END -->
