---
microservice: web-interface
type: note
status: active
tags:
- '#service/web-interface'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `web-interface/cmd/web-interface/main_test.go`.

> **Essential Process**:
> Verifies web interface route registration and rendering logic.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/cmd/web-interface/main.go.md|buildMainHTTPHandler]] (function: calls)
- [[web-interface/cmd/web-interface/main.go.md|isLoopbackCaller]] (function: calls)
- [[web-interface/cmd/web-interface/main.go.md|isStrictLoopbackCaller]] (function: calls)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (same_package)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Close]] (method: defines_method)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Critical]] (method: defines_method)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Debug]] (method: defines_method)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Error]] (method: defines_method)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Info]] (method: defines_method)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Warning]] (method: defines_method)
- [[web-interface/src/mfe/registry.go.md|NewRegistry]] (function: calls) — *NewRegistry instantiates a new Registry, loading existing services from disk.*
- [[web-interface/src/mfe/registry.go.md|Registry.EnsureFoundationalServices]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.RegisterExtended]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.RegisterHandlers]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|registry.go]] (imports)
- [[web-interface/src/renderer/renderer_test.go.md|renderer_test.go]] (imports)
<<<<<<< HEAD
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: calls)
- [[web-interface/src/router/dynamic.go.md|SetMFERegistry]] (function: calls)
=======
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: calls) — *GetMFERegistry returns the active MFE registry instance, if set.*
- [[web-interface/src/router/dynamic.go.md|SetMFERegistry]] (function: calls) — *SetMFERegistry associates the active MFE registry instance with the router.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[web-interface/src/router/mfe_proxy.go.md|mfe_proxy.go]] (imports)
- [[web-interface/src/router/router.go.md|RegisterRoutes]] (function: calls) — *RegisterRoutes initializes the web interface endpoints on the provided ServeMux.*

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/fleet_health_scenario_test.go.md|fleet_health_scenario_test.go]] (calls)
- [[web-interface/cmd/web-interface/fleet_health_scenario_test.go.md|fleet_health_scenario_test.go]] (same_package)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (calls)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (same_package)
- [[web-interface/cmd/web-interface/main_test.go.md|TestIsLoopbackCaller]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|TestMFEShellHeaderAndHeroStructure]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|TestOpenMFERegistrationAPIAndFluidLayout]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|TestProductionSplitMuxContractsAndAuth]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|TestSecondCheckIngest404AndReverseProxy]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|TestSetupRoutesAndRendering]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|TestSetupRoutesMFERouting]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|TestStaticJSEndpoints]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|ensureStandaloneTestConfig]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|fixture]] (constant: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|init]] (function: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Close]] (method: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Critical]] (method: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Debug]] (method: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Error]] (method: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Info]] (method: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger.Warning]] (method: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger]] (struct: belongs_to)
- [[web-interface/cmd/web-interface/main_test.go.md|mockLogger]] (struct: defines_method)
<!-- SYNC:END -->
