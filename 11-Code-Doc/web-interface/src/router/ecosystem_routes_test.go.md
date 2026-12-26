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
- [[web-interface/src/models/mindmap.go.md|mindmap.go]] (imports)
- [[web-interface/src/renderer/renderer.go.md|renderer.go]] (imports)
- [[web-interface/src/router/autodiscovery.go.md|GetStaticCategories]] (function: calls) — *GetStaticCategories returns a thread-safe deep copy of all discovered static categories.*
- [[web-interface/src/router/autodiscovery.go.md|autodiscovery.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestAutoDiscoveredLeftSidebarPagesRenderOK]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestEcosystemArchitectureEndpointAndDynamicPorts]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestEcosystemMindMapEndpointAndRouteRendering]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|TestVaultDocAndPersonasRoutesAndViewerRBAC]] (function: belongs_to)
- [[web-interface/src/router/ecosystem_routes_test.go.md|loadIsolatedEcosystemTestConfig]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
