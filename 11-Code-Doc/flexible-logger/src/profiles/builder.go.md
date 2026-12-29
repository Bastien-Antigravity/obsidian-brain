---
source: flexible-logger/src/profiles/builder.go
workspace: flexible-logger
type: code-mirror
status: auto-generated
last_sync: 2026-12-14T20:34:07.721567+00:00
---

# Mirror: builder.go

## 📝 Description
Automatically generated mirror for `flexible-logger/src/profiles/builder.go`.

> **Essential Process**:
> Declarative logger pipeline builder composing console, rolling file, and AppConfig-bound SafeSocket network sinks from a single ProfileSpec configuration. All internal builder diagnostics route through canonical 8-column error_handler levels (WARNING, ERROR, CRITICAL).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (imports)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalCritical]] (function: calls) — *when a critical subsystem (such as both primary and emergency audit logs) cannot continue.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *for genuine internal operation failures (e.g., file I/O, rotation, flush, or close errors).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalWarning]] (function: calls) — *or non-audit sink fallback).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/helpers/paths.go.md|ResolveLogPath]] (function: calls) — *5. filepath.Join(microservice-toolbox/utils.GetBaseDir(), "logs")*
- [[flexible-logger/src/helpers/paths.go.md|paths.go]] (imports)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|attachAsyncNetworkErrorHandler]] (function: calls)
- [[flexible-logger/src/profiles/common.go.md|attachNotifier]] (function: calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (same_package)
- [[flexible-logger/src/profiles/common.go.md|dialLiveCapability]] (function: calls)
- [[flexible-logger/src/profiles/common.go.md|resolveAppConfig]] (function: calls) — *legacy *distributed_config.Config into an AppConfig usable by conn_manager and helpers.*
- [[flexible-logger/src/profiles/common.go.md|resolveCapabilityHostPort]] (function: calls)
- [[flexible-logger/src/profiles/common.go.md|resolveLocalServiceString]] (function: calls)
- [[flexible-logger/src/profiles/common.go.md|resolveTransportIdentity]] (function: calls) — *log filenames (e.g. rag_engine_server -> rag-engine) while ignoring generic "common".*
- [[flexible-logger/src/profiles/common.go.md|scopedAppConfigForTransport]] (function: calls) — *cleanly even when Common.Name is unset or generic "common".*
- [[flexible-logger/src/serializers/capn_serializer.go.md|NewCapnpSerializer]] (function: calls)
- [[flexible-logger/src/serializers/capn_serializer.go.md|capn_serializer.go]] (imports)
- [[flexible-logger/src/serializers/text_serializer.go.md|NewTextSerializer]] (function: calls)
- [[flexible-logger/src/serializers/text_serializer.go.md|text_serializer.go]] (imports)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDrainTimeout]] (method: calls) — *SetDrainTimeout overrides the maximum duration Close() will wait for the buffer to drain.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropAlertInterval]] (method: calls) — *SetDropAlertInterval overrides the minimum duration between throttled buffer-drop alerts (default 60s).*
- [[flexible-logger/src/sink/async.go.md|NewAsyncSink]] (function: calls)
- [[flexible-logger/src/sink/async.go.md|async.go]] (imports)
- [[flexible-logger/src/sink/multi.go.md|NewMultiSink]] (function: calls)
- [[flexible-logger/src/sink/multi.go.md|multi.go]] (imports)
- [[flexible-logger/src/sink/rolling_file.go.md|NewRollingFileWriter]] (function: calls) — *NewRollingFileWriter initializes a new RollingFileWriter.*
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.SetSyncOnWrite]] (method: calls) — *SetSyncOnWrite controls whether each Write() calls file.Sync() (fsync) for local crash durability.*
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (imports)
- [[microservice-toolbox/go/pkg/config/accessors.go.md|accessors.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|args.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args_test.go.md|args_test.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader.go.md|loader.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader_test.go.md|loader_test.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|connection.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/connection_bench_test.go.md|connection_bench_test.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NetworkManager.WithPolicy]] (method: calls) — *WithPolicy configures custom retry policy parameters on NetworkManager.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NewNetworkManager]] (function: calls) — *If l is nil and ac is provided, ac.Logger is automatically inherited.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|manager.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/profiles/builder.go.md|BuildLogger]] (function: belongs_to) — *BuildLogger constructs a complete interfaces.Logger pipeline from a declarative ProfileSpec.*
- [[flexible-logger/src/profiles/builder.go.md|ConsoleSpec]] (struct: belongs_to) — *ConsoleSpec configures stderr console output for a logger profile.*
- [[flexible-logger/src/profiles/builder.go.md|FileSpec]] (struct: belongs_to) — *FileSpec configures local rolling file persistence for a logger profile.*
- [[flexible-logger/src/profiles/builder.go.md|NetworkSpec]] (struct: belongs_to) — *NetworkSpec configures Cap'n Proto SafeSocket network streaming to log-server.*
- [[flexible-logger/src/profiles/builder.go.md|NetworkStrategyCloud]] (constant: belongs_to) — *NetworkStrategyCloud uses exponential backoff tuned for containerized pod startup ordering.*
- [[flexible-logger/src/profiles/builder.go.md|NetworkStrategyCritical]] (constant: belongs_to) — *NetworkStrategyCritical uses indefinite retry backoff for synchronous blocking audit streams.*
- [[flexible-logger/src/profiles/builder.go.md|NetworkStrategyPerformance]] (constant: belongs_to) — *NetworkStrategyPerformance uses aggressive non-blocking timeouts for low-latency streaming.*
- [[flexible-logger/src/profiles/builder.go.md|NetworkStrategy]] (struct: belongs_to) — *NetworkStrategy selects the microservice-toolbox connection resilience policy.*
- [[flexible-logger/src/profiles/builder.go.md|ProfileSpec]] (struct: belongs_to) — *ProfileSpec declaratively defines a complete logger pipeline topology.*
- [[flexible-logger/src/profiles/builder.go.md|assembleSinks]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|buildConsoleSink]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|buildFileSink]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|buildNetworkSink]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|defaultFileMaxBackups]] (constant: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|defaultFileMaxBytes]] (constant: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|newStrategyManager]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|openAuditEmergencyFile]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|resolveLocalDuration]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|resolveLocalInt64]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|selectTextOrJSONSerializer]] (function: belongs_to)
- [[flexible-logger/src/profiles/builder.go.md|wrapOptionalAsync]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (calls)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (same_package)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (calls)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
