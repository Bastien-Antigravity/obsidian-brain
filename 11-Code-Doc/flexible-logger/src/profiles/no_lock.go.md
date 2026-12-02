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
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *It formats the error as a LogEntry to maintain consistency.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/factory/logger_factory.go.md|CreateLogEngine]] (function: calls) — *CreateLogEngine creates a new fully configured LogEngine instance.*
- [[flexible-logger/src/factory/logger_factory.go.md|logger_factory.go]] (imports)
- [[flexible-logger/src/helpers/paths.go.md|GetLogPath]] (function: calls) — *If name is empty, it falls back to the executable name.*
- [[flexible-logger/src/helpers/paths.go.md|paths.go]] (imports)
- [[flexible-logger/src/interfaces/sink.go.md|sink.go]] (imports)
- [[flexible-logger/src/models/notif_message.go.md|notif_message.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|attachNotifier]] (function: calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (same_package)
- [[flexible-logger/src/profiles/common.go.md|publicIPPtr]] (function: calls)
- [[flexible-logger/src/profiles/common.go.md|resolveServerCap]] (function: calls)
- [[flexible-logger/src/serializers/capn_serializer.go.md|NewCapnpSerializer]] (function: calls)
- [[flexible-logger/src/serializers/text_serializer.go.md|NewTextSerializer]] (function: calls)
- [[flexible-logger/src/serializers/text_serializer.go.md|text_serializer.go]] (imports)
- [[flexible-logger/src/sink/async.go.md|NewAsyncSink]] (function: calls)
- [[flexible-logger/src/sink/console.go.md|NewConsoleSink]] (function: calls)
- [[flexible-logger/src/sink/multi.go.md|NewMultiSink]] (function: calls)
- [[flexible-logger/src/sink/rolling_file.go.md|NewRollingFileWriter]] (function: calls) — *NewRollingFileWriter initializes a new RollingFileWriter.*
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (imports)
- [[flexible-logger/src/sink/writer.go.md|NewWriterSink]] (function: calls)

### 🔌 Consumers (Inbound)
- [[flexible-logger/cmd/test-log-server/connection_test.go.md|connection_test.go]] (calls)
- [[flexible-logger/cmd/test-log-server/main.go.md|main.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|NewNoLockLogger]] (function: belongs_to) — *- Notif (Async)*
- [[flexible-logger/src/profiles/notif_logger.go.md|notif_logger.go]] (calls)
- [[flexible-logger/src/profiles/notif_logger.go.md|notif_logger.go]] (same_package)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (calls)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (same_package)
<!-- SYNC:END -->
