---
source: sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go
workspace: sandbox-testing
type: code-mirror
status: auto-generated
last_sync: 2026-12-28T18:38:21.162319+00:00
---

# Mirror: flexible_logger_dropin_test.go

## 📝 Description
Automatically generated mirror for `sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go`.

> **Essential Process**:
> Zone-2 cross-repository drop-in replacement and separation-of-concerns (SoC) scenario suite for flexible-logger. Proves that flexible-logger plugs directly into safe-socket, distributed-config, microservice-toolbox, and universal-logger with zero adapters, strict metadata/lifecycle SoC boundaries, accurate caller attribution, literal-% 0-arg safety, AppConfig-driven LiveConfig endpoint failover, independent Cap'n Proto NotifierMsg alerts, and zero hot-path logging recursion.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (imports)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/models/level.go.md|Level]] (struct: calls) — *Level defines log levels*
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/models/level_test.go.md|level_test.go]] (imports)
- [[flexible-logger/src/profiles/builder.go.md|BuildLogger]] (function: calls) — *BuildLogger constructs a complete interfaces.Logger pipeline from a declarative ProfileSpec.*
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (imports)
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.GetListenAddr]] (method: calls) — *GetListenAddr returns the configured TCP listen address for a capability.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|AppConfig.SetLogger]] (method: calls) — *SetLogger updates the logger after instantiation and propagates it to distributed-config.*
- [[microservice-toolbox/go/pkg/config/accessors.go.md|accessors.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|args.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|stdlibShadowValue.String]] (method: calls)
- [[microservice-toolbox/go/pkg/config/args_test.go.md|args_test.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader.go.md|LoadConfigWithLogger]] (function: calls) — *LoadConfigWithLogger loads the configuration with an explicit logger and layered priority.*
- [[microservice-toolbox/go/pkg/config/loader.go.md|LoadConfig]] (function: calls) — *3. Env Vars (Lowest)*
- [[microservice-toolbox/go/pkg/config/loader.go.md|loader.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader_test.go.md|loader_test.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|ManagedConnection.Receive]] (method: calls) — *any lock that could block concurrent Write() or Close() calls.*
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|connection.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/connection_bench_test.go.md|connection_bench_test.go]] (imports)
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NetworkManager.ConnectCapability]] (method: calls) — *and establishes a lock-free ManagedConnection bound to AppConfig. On 3 failed attempts, it automatically syncs AppCon...*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NewNetworkManager]] (function: calls) — *If l is nil and ac is provided, ac.Logger is automatically inherited.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|manager.go]] (imports)
- [[microservice-toolbox/go/pkg/logger/logger.go.md|logger.go]] (imports)
- [[microservice-toolbox/go/pkg/logger/logger.go.md|noOpLogger.Error]] (method: calls)
- [[microservice-toolbox/go/pkg/logger/logger.go.md|noOpLogger.Info]] (method: calls)
- [[microservice-toolbox/go/pkg/logger/logger_test.go.md|logger_test.go]] (imports)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInSink.Close]] (method: defines_method)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInSink.Write]] (method: defines_method)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInSink.snapshot]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|TestFlexibleLoggerDropIn_FoundationSoCCallerParityAndLifecycleIsolation]] (function: belongs_to)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|TestFlexibleLoggerDropIn_LiveEndpointFailoverCapnpAlertsAndAntiRecursion]] (function: belongs_to)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|capnpLogServer]] (struct: belongs_to) — *1. Start two in-process Cap'n Proto log-servers (initial + failover) and a notif-server*
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInRecord]] (struct: belongs_to)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInSink.Close]] (method: belongs_to)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInSink.Write]] (method: belongs_to)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInSink.snapshot]] (method: belongs_to)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInSink]] (struct: belongs_to)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexDropInSink]] (struct: defines_method)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|frameCount]] (constant: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
