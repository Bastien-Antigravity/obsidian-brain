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
Automatically generated mirror for `web-interface/src/router/dynamic.go`.

> **Essential Process**:
> Coordinates dynamic REST API, OpenMFE inspector, system telemetry, FastMCP, Obsidian knowledge graph, and reverse-proxy route registration for web-interface.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/mfe/handlers.go.md|handlers.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|registry.go]] (imports)
- [[web-interface/src/router/auth_routes.go.md|auth_routes.go]] (same_package)
- [[web-interface/src/router/auth_routes.go.md|registerAuthAndToolboxRoutes]] (function: calls)
- [[web-interface/src/router/iam_routes.go.md|iam_routes.go]] (same_package)
- [[web-interface/src/router/iam_routes.go.md|registerIAMRoutes]] (function: calls)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (same_package)
- [[web-interface/src/router/mcp_brain_routes.go.md|registerMCPAndBrainRoutesWithSession]] (function: calls)
- [[web-interface/src/router/system_routes.go.md|registerSystemAndTelemetryRoutes]] (function: calls)
- [[web-interface/src/router/system_routes.go.md|system_routes.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (imports)
- [[web-interface/src/router/auth_routes.go.md|auth_routes.go]] (calls)
- [[web-interface/src/router/auth_routes.go.md|auth_routes.go]] (same_package)
- [[web-interface/src/router/dynamic.go.md|GetIAMManager]] (function: belongs_to) — *GetIAMManager returns the active IAM Manager instance, if set.*
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: belongs_to) — *GetMFERegistry returns the active MFE registry instance, if set.*
- [[web-interface/src/router/dynamic.go.md|RegisterDynamicRoutes]] (function: belongs_to) — *RegisterDynamicRoutes binds all API, Stock query, and OpenMFE dynamic routes.*
- [[web-interface/src/router/dynamic.go.md|SetIAMManager]] (function: belongs_to) — *SetIAMManager associates the active IAM Manager instance with the router.*
- [[web-interface/src/router/dynamic.go.md|SetMFERegistry]] (function: belongs_to) — *SetMFERegistry associates the active MFE registry instance with the router.*
- [[web-interface/src/router/iam_routes.go.md|iam_routes.go]] (calls)
- [[web-interface/src/router/iam_routes.go.md|iam_routes.go]] (same_package)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (calls)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (same_package)
- [[web-interface/src/router/system_routes.go.md|system_routes.go]] (calls)
- [[web-interface/src/router/system_routes.go.md|system_routes.go]] (same_package)
- [[web-interface/src/server/gateway.go.md|gateway.go]] (calls)
- [[web-interface/src/server/gateway.go.md|gateway.go]] (imports)
<!-- SYNC:END -->
