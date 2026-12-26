---
source: web-interface/src/router/mcp_brain_routes.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:19.874578
---

# Mirror: mcp_brain_routes.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/mcp_brain_routes.go`.

> **Essential Process**:
> Registers FastMCP inspection/invocation routes (/api/v1/mcp/{tools,call,history}) and Obsidian brain discovery & knowledge graph routes (/api/v1/brains, /api/v1/brain/graph, /api/v1/graph).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/auth/oidc.go.md|oidc.go]] (imports)
- [[web-interface/src/auth/rbac.go.md|EvaluateSessionResource]] (function: calls) — *EvaluateSessionResource evaluates effective IAM access for the current HTTP session.*
- [[web-interface/src/auth/rbac.go.md|rbac.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/mfe/registry.go.md|Registry.List]] (method: calls) — *Sorted deterministically by Layer, Priority, Category, NavTitle, Name, and RegisteredAt.*
- [[web-interface/src/router/dynamic.go.md|GetIAMManager]] (function: calls) — *GetIAMManager returns the active IAM Manager instance, if set.*
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: calls) — *GetMFERegistry returns the active MFE registry instance, if set.*
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (imports)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (calls)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)
- [[web-interface/src/router/iam_routes.go.md|iam_routes.go]] (calls)
- [[web-interface/src/router/iam_routes.go.md|iam_routes.go]] (same_package)
- [[web-interface/src/router/mcp_brain_routes.go.md|collectEnrichedBrainsCatalog]] (function: belongs_to)
- [[web-interface/src/router/mcp_brain_routes.go.md|convertRAGBrainGraph]] (function: belongs_to)
- [[web-interface/src/router/mcp_brain_routes.go.md|recordMCPCall]] (function: belongs_to)
- [[web-interface/src/router/mcp_brain_routes.go.md|registerMCPAndBrainRoutesWithSession]] (function: belongs_to)
- [[web-interface/src/router/mcp_brain_routes.go.md|registerMCPAndBrainRoutes]] (function: belongs_to)
- [[web-interface/src/router/mcp_brain_routes.go.md|resolveFastMCPBaseURL]] (function: belongs_to) — *resolveFastMCPBaseURL resolves the root HTTP base URL of the FastMCP daemon directly from config.*
- [[web-interface/src/router/mcp_brain_routes.go.md|resolveMCPURL]] (function: belongs_to) — *resolveMCPURL resolves the authoritative FastMCP HTTP/SSE endpoint for RAG Engine directly from config.*
- [[web-interface/src/server/gateway.go.md|gateway.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
