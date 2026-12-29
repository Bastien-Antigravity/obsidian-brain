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
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Debug]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Error]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Info]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Warning]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (imports)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: calls)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/models/level_test.go.md|level_test.go]] (imports)
- [[flexible-logger/src/profiles/builder.go.md|BuildLogger]] (function: calls) — *BuildLogger constructs a complete interfaces.Logger pipeline from a declarative ProfileSpec.*
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (same_package)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (same_package)
- [[flexible-logger/src/profiles/common.go.md|liveCapWriter.Close]] (method: calls)
- [[flexible-logger/src/profiles/common.go.md|resolveTransportIdentity]] (function: calls) — *log filenames (e.g. rag_engine_server -> rag-engine) while ignoring generic "common".*
- [[flexible-logger/src/profiles/profiles_test.go.md|SlowSink.Close]] (method: defines_method)
- [[flexible-logger/src/profiles/profiles_test.go.md|SlowSink.Write]] (method: defines_method)
- [[microservice-toolbox/go/pkg/config/accessors.go.md|accessors.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args.go.md|args.go]] (imports)
- [[microservice-toolbox/go/pkg/config/args_test.go.md|args_test.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader.go.md|loader.go]] (imports)
- [[microservice-toolbox/go/pkg/config/loader_test.go.md|loader_test.go]] (imports)
- [[microservice-toolbox/go/pkg/connectivity/resolver.go.md|NewResolver]] (function: calls) — *NewResolver creates a new network resolver.*
- [[microservice-toolbox/go/pkg/connectivity/resolver.go.md|resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/profiles/profiles_test.go.md|SlowSink.Close]] (method: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|SlowSink.Write]] (method: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|SlowSink]] (struct: belongs_to) — *SlowSink for testing Audit blocking*
- [[flexible-logger/src/profiles/profiles_test.go.md|SlowSink]] (struct: defines_method) — *SlowSink for testing Audit blocking*
- [[flexible-logger/src/profiles/profiles_test.go.md|TestAllProfiles]] (function: belongs_to) — *TestAllProfiles verifies that all 8 logger profiles boot cleanly (including nil config) and log without panicking.*
- [[flexible-logger/src/profiles/profiles_test.go.md|TestAuditLogger_Blocking]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestAuditLogger_EmergencyFileFallback]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestAuditLogger_MissingConfig_WarnsAndDoesNotPanic]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestBuildLogger_AppConfigLiveEndpointMigrationAndLocalSettings]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestBuildLogger_CustomDeclarativeProfile]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestBuildLogger_StrictTLSModePropagatesLocalCerts]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestNotifLogger_LocalQueue]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestProfile_AppNamePropagation]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestResolveTransportIdentity_UsesConcreteCommonName]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|TestStandardLogger_ColdBootDoesNotBlockWhenLogServerOffline]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|generateTestMTLSFiles]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|probeLoopback]] (function: belongs_to) — *in the test execution environment without polluting any test listener's backlog.*
- [[flexible-logger/src/profiles/profiles_test.go.md|sentinel]] (constant: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|startTestServer]] (function: belongs_to) — *tested using "Integration Tests" with a local mock server.*
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (imports)
<!-- SYNC:END -->
