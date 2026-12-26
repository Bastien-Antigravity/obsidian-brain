---
source: web-interface/src/router/ecosystem_routes_test.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-25T22:31:46.089648+00:00
---

# Mirror: ecosystem_routes_test.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/ecosystem_routes_test.go`.

> **Essential Process**:
> Unit tests for the dynamic Ecosystem Architecture API, Obsidian Vault Document & Squad Personas routes, RBAC viewer accessibility, and SSR rendering of all auto-discovered Left #Sidebar explorer pages.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Close]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Critical]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Debug]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Error]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Info]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.LogWithCaller]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Logon]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Logout]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Report]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Schedule]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Stream]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Trade]] (method: defines_method)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/home_dynamic_test.go.md|home_dynamic_test.go]] (imports)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestAutoDiscoveredLeftSidebarPagesRenderOK]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestEcosystemArchitectureEndpointAndDynamicPorts]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestEcosystemMindMapEndpointAndRouteRendering]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestMultiBrainDiscoveryDisklessRAGFallbackAndBrainScopedMesh]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestTelemetryLogCanonicalLevelsAndLogWithCaller]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestVaultDocAndPersonasRoutesAndViewerRBAC]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|loadIsolatedEcosystemTestConfig]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCallerEntry]] (struct: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Close]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Critical]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Debug]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Error]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Info]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.LogWithCaller]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Logon]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Logout]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Report]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Schedule]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Stream]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Trade]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger.Warning]] (method: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger]] (struct: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|telemetryCaptureLogger]] (struct: defines_method)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
