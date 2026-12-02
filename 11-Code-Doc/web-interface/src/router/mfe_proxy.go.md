---
source: web-interface/src/router/mfe_proxy.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-11-29T01:26:25.092783
---

# Mirror: mfe_proxy.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/mfe_proxy.go`.

> **Essential Process**:
> Provides a same-origin keep-alive HTTP/SSE reverse proxy gateway between the operator browser UI and backend microservices, plus a shared pooled HTTP transport for fast internal service-to-service introspection bridges.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: calls) — *GetMFERegistry returns the active MFE registry instance, if set.*
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)
- [[web-interface/src/router/dynamic.go.md|getSubCapabilityAddr]] (function: calls) — *getSubCapabilityAddr extracts host:port for a nested capability block (e.g. capabilities.rag_engine.mcp).*
- [[web-interface/src/router/dynamic.go.md|normalizeCapKey]] (function: calls) — *normalizeCapKey normalizes capability identifiers to canonical snake_case capability keys.*
- [[web-interface/src/router/router_test.go.md|router_test.go]] (same_package)
- [[web-interface/src/router/router_test.go.md|testLogger.Error]] (method: calls)

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/fleet_health_scenario_test.go.md|fleet_health_scenario_test.go]] (imports)
- [[web-interface/cmd/web-interface/home_dynamic_test.go.md|home_dynamic_test.go]] (imports)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (imports)
- [[web-interface/cmd/web-interface/main_test.go.md|main_test.go]] (imports)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (calls)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)
- [[web-interface/src/router/mfe_proxy.go.md|parseUpstreamBaseURL]] (function: belongs_to)
- [[web-interface/src/router/mfe_proxy.go.md|proxyToMicroservice]] (function: belongs_to) — *proxyToMicroservice streams requests/SSE over the shared keep-alive transport to a target microservice.*
- [[web-interface/src/router/mfe_proxy.go.md|registerReverseProxyRoutes]] (function: belongs_to) — *microservices through web-interface without cross-origin CORS preflights or exposed ports.*
- [[web-interface/src/router/mfe_proxy.go.md|resolveMicroserviceHTTPTarget]] (function: belongs_to) — *resolveMicroserviceHTTPTarget resolves the HTTP/REST upstream URL for a capability dynamically.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
