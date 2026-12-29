---
source: flexible-logger/src/profiles/common.go
workspace: flexible-logger
type: code-mirror
status: auto-generated
<<<<<<< HEAD
last_sync: 2026-12-02T18:15:08.929750
=======
last_sync: 2026-11-29T15:48:55.754961
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
---

# Mirror: common.go

## 📝 Description
Automatically generated mirror for `flexible-logger/src/profiles/common.go`.

> **Essential Process**:
> Shared profile helpers binding conn_manager directly to validated AppConfig for capability address resolution, local.<service>.tls + common.tls_mode mTLS propagation, zero-overhead LiveConfig endpoint failover on reconnect, and notifier / throttled drop-alert wiring across all logger profiles.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (imports)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *for genuine internal operation failures (e.g., file I/O, rotation, flush, or close errors).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportTransientReconnectWarning]] (function: calls) — *starting after watchdog-agent), preventing unthrottled ERROR floods from burying root causes.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/notifier/remote_notifier.go.md|NewRemoteNotifierWithDialer]] (function: calls) — *NewRemoteNotifierWithDialer creates a RemoteNotifier using a custom connection dialer.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|remote_notifier.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter.Close]] (method: defines_method)
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter.Write]] (method: defines_method)
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter.refreshEndpoint]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDrainTimeout]] (method: calls) — *SetDrainTimeout overrides the maximum duration Close() will wait for the buffer to drain.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropAlertInterval]] (method: calls) — *SetDropAlertInterval overrides the minimum duration between throttled buffer-drop alerts (default 60s).*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropNotifier]] (method: calls) — *SetDropNotifier attaches a Notifier (e.g., RemoteNotifier / Telegram) to receive throttled buffer saturation alerts.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetOnError]] (method: calls)
- [[flexible-logger/src/sink/async.go.md|async.go]] (imports)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Close]] (method: calls)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Write]] (method: calls)
- [[flexible-logger/src/sink/multi.go.md|multi.go]] (imports)
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (imports)
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.GetListenAddr]] (method: calls) — *GetListenAddr returns the configured TCP listen address for a capability.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.GetLocalString]] (method: calls) — *Returns an empty string if the key does not exist or is nil.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.GetLocalTLSConfig]] (method: calls) — *Precedence: local.<serviceKey>.tls (exact, then '-'/'_' normalized) -> local.tls.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.GetPublicIP]] (method: calls) — *GetPublicIP returns the configured public IP from common.public_ip.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|accessors.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|args.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args_test.go.md|args_test.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader.go.md|loader.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader_test.go.md|loader_test.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|Endpoint]] (struct: calls) — *Precalculates Address on the cold path to eliminate hot-path formatting and parsing.*
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|ManagedConnection.UpdateEndpoint]] (method: calls) — *UpdateEndpoint atomically updates the target destination IP and Port.*
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|NewEndpoint]] (function: calls) — *NewEndpoint builds an immutable Endpoint on the cold path.*
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|connection.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/connection_bench_test.go.md|connection_bench_test.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NetworkManager.ConnectEndpoint]] (method: calls) — *ConnectEndpoint establishes a connection using the specified mode with an immutable Endpoint pointer.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NetworkManager.WithPolicy]] (method: calls) — *WithPolicy configures custom retry policy parameters on NetworkManager.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NewNetworkManager]] (function: calls) — *If l is nil and ac is provided, ac.Logger is automatically inherited.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|manager.go]] (imports)
- [[microservice-toolbox/go/pkg/connectivity/resolver.go.md|NewResolver]] (function: calls) — *NewResolver creates a new network resolver.*
- [[microservice-toolbox/go/pkg/connectivity/resolver.go.md|resolver.go]] (imports)
- [[microservice-toolbox/go/pkg/logger/logger.go.md|EnsureSafeLogger]] (function: calls) — *preventing nil-pointer dereferences in reusable library components and tests.*
- [[microservice-toolbox/go/pkg/logger/logger.go.md|logger.go]] (imports)
- [[microservice-toolbox/go/pkg/logger/logger_test.go.md|logger_test.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (calls)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (same_package)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (same_package)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (calls)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (same_package)
- [[flexible-logger/src/profiles/common.go.md|attachAsyncNetworkErrorHandler]] (function: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|attachNotifier]] (function: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|dialLiveCapability]] (function: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter.Close]] (method: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter.Write]] (method: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter.refreshEndpoint]] (method: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter]] (struct: belongs_to) — *preserving the canonical "auto-hello:<service>" handshake profile.*
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter]] (struct: defines_method) — *preserving the canonical "auto-hello:<service>" handshake profile.*
- [[flexible-logger/src/profiles/common.go.md|resolveAppConfig]] (function: belongs_to) — *legacy *distributed_config.Config into an AppConfig usable by conn_manager and helpers.*
- [[flexible-logger/src/profiles/common.go.md|resolveCapabilityHostPort]] (function: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|resolveLocalServiceString]] (function: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|resolveTransportIdentity]] (function: belongs_to) — *log filenames (e.g. rag_engine_server -> rag-engine) while ignoring generic "common".*
- [[flexible-logger/src/profiles/common.go.md|scopedAppConfigForTransport]] (function: belongs_to) — *cleanly even when Common.Name is unset or generic "common".*
- [[flexible-logger/src/profiles/common.go.md|transientReconnectWarningWindow]] (constant: belongs_to)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (calls)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (same_package)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (calls)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (same_package)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (same_package)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (calls)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (same_package)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (same_package)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
