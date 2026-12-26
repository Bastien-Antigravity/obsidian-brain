---
source: web-interface/src/router/system_routes.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:19.286959
---

# Mirror: system_routes.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/system_routes.go`.

> **Essential Process**:
> Registers core system observability and telemetry HTTP API endpoints covering fleet health, service registry, AI initialization context, WireTap mesh topology/ingestion/toggling, log-server streaming bridges, and frontend log intake.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/auth/oidc.go.md|oidc.go]] (imports)
- [[web-interface/src/auth/rbac.go.md|EvaluateSessionResource]] (function: calls) — *EvaluateSessionResource evaluates effective IAM access for the current HTTP session.*
- [[web-interface/src/auth/rbac.go.md|rbac.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/router/dynamic.go.md|GetIAMManager]] (function: calls) — *GetIAMManager returns the active IAM Manager instance, if set.*
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (imports)
- [[web-interface/src/router/system_routes.go.md|dispatchTypedLog]] (function: belongs_to)
- [[web-interface/src/router/system_routes.go.md|filterMeshTopologyForSession]] (function: belongs_to)
- [[web-interface/src/router/system_routes.go.md|filterServiceRegistryForSession]] (function: belongs_to)
- [[web-interface/src/router/system_routes.go.md|parseCanonicalTelemetryLevel]] (function: belongs_to)
- [[web-interface/src/router/system_routes.go.md|registerSystemAndTelemetryRoutes]] (function: belongs_to)
- [[web-interface/src/server/gateway.go.md|gateway.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
