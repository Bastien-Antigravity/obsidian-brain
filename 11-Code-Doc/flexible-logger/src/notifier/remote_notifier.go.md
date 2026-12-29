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
Automatically generated mirror for `flexible-logger/src/notifier/remote_notifier.go`.

> **Essential Process**:
> Lock-free asynchronous Cap'n Proto notification dispatcher streaming alerts over SafeSocket TCP to notif-server. Failure policy: Drop-Newest + throttled WARNING on saturation; atomic in-flight sender drain + bounded drain timeout with fast abort on Close().

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *for genuine internal operation failures (e.g., file I/O, rotation, flush, or close errors).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportTransientReconnectWarning]] (function: calls) — *starting after watchdog-agent), preventing unthrottled ERROR floods from burying root causes.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Close]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.DroppedCount]] (method: defines_method) — *DroppedCount returns the total number of remote notifications dropped due to buffer saturation or shutdown abort.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Notify]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.SetDrainTimeout]] (method: defines_method) — *SetDrainTimeout overrides the maximum duration Close() waits for queued notifications to drain.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.SetDropAlertInterval]] (method: defines_method) — *SetDropAlertInterval overrides the minimum duration between throttled queue-drop alerts (default 60s).*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.SetOnDropAlert]] (method: defines_method) — *SetOnDropAlert registers an optional callback invoked at most once per dropAlertInterval when notifications are dropped.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.closeActiveConn]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.closeSendAndWait]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.enterSend]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.getDrainTimeout]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.leaveSend]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.markClosed]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.maybeTriggerDropAlert]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.serialize]] (method: defines_method) — *and recycles the single-segment arena via msg.Release().*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.worker]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.getDrainTimeout]] (method: calls)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.maybeTriggerDropAlert]] (method: calls)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.worker]] (method: calls)
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.GetListenAddr]] (method: calls) — *GetListenAddr returns the configured TCP listen address for a capability.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.GetPublicIP]] (method: calls) — *GetPublicIP returns the configured public IP from common.public_ip.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|accessors.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|args.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|stdlibShadowValue.Set]] (method: calls)
- [[microservice-toolbox/go/pkg/config/args_test.go.md|args_test.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader.go.md|loader.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader_test.go.md|loader_test.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|ManagedConnection.Close]] (method: calls) — *Close terminates the connection and stops the reconnection loop.*
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|ManagedConnection.Write]] (method: calls) — *Write sends data over the connection, lock-free on the hot path.*
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|NewEndpoint]] (function: calls) — *NewEndpoint builds an immutable Endpoint on the cold path.*
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|connection.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/connection_bench_test.go.md|connection_bench_test.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NetworkManager.ConnectEndpoint]] (method: calls) — *ConnectEndpoint establishes a connection using the specified mode with an immutable Endpoint pointer.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NetworkManager.Connect]] (method: calls) — *Connect establishes a connection using raw parameters (backwards compatibility).*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NetworkManager.WithPolicy]] (method: calls) — *WithPolicy configures custom retry policy parameters on NetworkManager.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NewNetworkManager]] (function: calls) — *If l is nil and ac is provided, ac.Logger is automatically inherited.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NewPerformanceStrategy]] (function: calls) — *NewPerformanceStrategy creates a manager for high-performance services with background reconnection.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|manager.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (calls)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/notifier/notifier_test.go.md|notifier_test.go]] (calls)
- [[flexible-logger/src/notifier/notifier_test.go.md|notifier_test.go]] (same_package)
- [[flexible-logger/src/notifier/remote_notifier.go.md|NewRemoteNotifierFromAppConfig]] (function: belongs_to) — *resolving notif_server via GetListenAddr and propagating local TLS/mTLS configuration.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|NewRemoteNotifierWithDialer]] (function: belongs_to) — *NewRemoteNotifierWithDialer creates a RemoteNotifier using a custom connection dialer.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|NewRemoteNotifier]] (function: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Close]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.DroppedCount]] (method: belongs_to) — *DroppedCount returns the total number of remote notifications dropped due to buffer saturation or shutdown abort.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Notify]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.SetDrainTimeout]] (method: belongs_to) — *SetDrainTimeout overrides the maximum duration Close() waits for queued notifications to drain.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.SetDropAlertInterval]] (method: belongs_to) — *SetDropAlertInterval overrides the minimum duration between throttled queue-drop alerts (default 60s).*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.SetOnDropAlert]] (method: belongs_to) — *SetOnDropAlert registers an optional callback invoked at most once per dropAlertInterval when notifications are dropped.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.closeActiveConn]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.closeSendAndWait]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.enterSend]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.getDrainTimeout]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.leaveSend]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.markClosed]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.maybeTriggerDropAlert]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.serialize]] (method: belongs_to) — *and recycles the single-segment arena via msg.Release().*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.worker]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier]] (struct: belongs_to) — *atomic send/shutdown coordination.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier]] (struct: defines_method) — *atomic send/shutdown coordination.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|defaultNotifAlertWindow]] (constant: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|defaultNotifBufferSize]] (constant: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|defaultNotifDrainWait]] (constant: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|defaultNotifStopGrace]] (constant: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|minNotifStopGrace]] (constant: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|newRemoteNotifierWithConn]] (function: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|notifClosingBit]] (constant: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
<!-- SYNC:END -->
