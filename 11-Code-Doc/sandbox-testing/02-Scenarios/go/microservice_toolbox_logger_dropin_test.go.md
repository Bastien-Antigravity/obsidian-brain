---
source: sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go
workspace: sandbox-testing
type: code-mirror
status: auto-generated
last_sync: 2026-12-28T11:28:36.668576+00:00
---

# Mirror: microservice_toolbox_logger_dropin_test.go

## 📝 Description
Automatically generated mirror for `sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go`.

> **Essential Process**:
> Zone-2 cross-repository drop-in logger replacement scenarios validating that flexible-logger, universal-logger, safe-socket, and distributed-config loggers plug directly into every microservice-toolbox module with zero adapters, populate accurate automatic caller metadata (Filename, LineNumber, FunctionName), preserve caller-owned logger lifecycles across module shutdowns, and exhibit zero recursive feedback loops when a flexible-logger Cap'n Proto network sink streams over conn_manager / safe-socket itself.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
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
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NetworkManager.Connect]] (method: calls) — *Connect establishes a connection using raw parameters (backwards compatibility).*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NewNetworkManager]] (function: calls) — *If l is nil and ac is provided, ac.Logger is automatically inherited.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|NewPerformanceStrategy]] (function: calls) — *NewPerformanceStrategy creates a manager for high-performance services with background reconnection.*
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|manager.go]] (imports)
- [[microservice-toolbox/go/pkg/logger/logger.go.md|logger.go]] (imports)
- [[microservice-toolbox/go/pkg/logger/logger.go.md|noOpLogger.Info]] (method: calls)
- [[microservice-toolbox/go/pkg/logger/logger_test.go.md|logger_test.go]] (imports)
- [[microservice-toolbox/go/pkg/notification/client.go.md|NewClientWithTarget]] (function: calls) — *This is suitable for unit tests, custom service meshes, and explicit endpoint configurations.*
- [[microservice-toolbox/go/pkg/notification/client.go.md|client.go]] (imports)
- [[microservice-toolbox/go/pkg/spec/spec.go.md|PublishSync]] (function: calls) — *returns error immediately.*
- [[microservice-toolbox/go/pkg/spec/spec.go.md|spec.go]] (imports)
- [[microservice-toolbox/go/pkg/teleremote/client.go.md|NewTeleClient]] (function: calls) — *Local endpoint identity defaults to OS hostname and port 0 (overrideable via SetLocalEndpoint or NewTeleClientFromCon...*
- [[microservice-toolbox/go/pkg/teleremote/client.go.md|client.go]] (imports)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturingFlexSink.Close]] (method: defines_method)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturingFlexSink.Write]] (method: defines_method)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturingFlexSink.snapshot]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|TestMicroserviceToolboxLoggerDropIn_MultiModuleMetadataAndLifecycleIsolation]] (function: belongs_to)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|TestMicroserviceToolboxLoggerDropIn_NetworkSinkAntiRecursion]] (function: belongs_to)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturedEntry]] (struct: belongs_to)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturingFlexSink.Close]] (method: belongs_to)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturingFlexSink.Write]] (method: belongs_to)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturingFlexSink.snapshot]] (method: belongs_to)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturingFlexSink]] (struct: belongs_to)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|capturingFlexSink]] (struct: defines_method)
- [[sandbox-testing/02-Scenarios/go/microservice_toolbox_logger_dropin_test.go.md|frameCount]] (constant: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
