---
source: web-interface/src/server/gateway.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:15.811465
---

# Mirror: gateway.go

## 📝 Description
Automatically generated mirror for `web-interface/src/server/gateway.go`.

> **Essential Process**:
> Constructs the split public/protected HTTP ingress gateway handler for web-interface, enforcing strict M2M vs. authenticated browser IAM policies, zero-leakage OpenMFE/static/DB filtering, RFC 6238 TOTP Step-Up MFA, CSRF protection, session management, and route registration. FAILURE POLICY: Fail-Closed — unauthenticated non-M2M API requests receive 401 Unauthorized, unauthorized resources return 403 Forbidden, and 2FA-gated menus without active step-up return 428 Precondition Required / Step-Up Gate.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/auth/oidc.go.md|oidc.go]] (imports)
- [[web-interface/src/auth/rbac.go.md|EnforceIAMMiddleware]] (function: calls) — *Brain-scope isolation, and RFC 6238 TOTP Step-Up MFA ("Sudo Mode") on all protected routes.*
- [[web-interface/src/auth/rbac.go.md|EvaluateSessionResource]] (function: calls) — *EvaluateSessionResource evaluates effective IAM access for the current HTTP session.*
- [[web-interface/src/auth/rbac.go.md|IsSessionIAMAdmin]] (function: calls) — *IsSessionIAMAdmin reports whether the active session holds IAM Admin privileges.*
- [[web-interface/src/auth/rbac.go.md|SessionIAMUserID]] (function: calls) — *SessionIAMUserID returns the IAM user identifier associated with an active session.*
- [[web-interface/src/auth/rbac.go.md|SessionIsBreakGlass]] (function: calls) — *or a legacy admin session without an explicit IAM user record.*
- [[web-interface/src/auth/rbac.go.md|SessionMFAVerifiedUntil]] (function: calls) — *SessionMFAVerifiedUntil returns the UTC unix timestamp when the active 15m Step-Up window expires.*
- [[web-interface/src/auth/rbac.go.md|SessionRole]] (function: calls) — *backward compatibility with legacy single-role sessions.*
- [[web-interface/src/auth/rbac.go.md|rbac.go]] (imports)
- [[web-interface/src/mfe/handlers.go.md|Registry.HandleGetContracts]] (method: calls) — *HandleGetContracts serves the ContractsEnvelope JSON published for a registered microservice.*
- [[web-interface/src/mfe/handlers.go.md|Registry.HandleList]] (method: calls) — *HandleList serves the ETag-negotiated, optionally IAM-filtered OpenMFE service list.*
- [[web-interface/src/mfe/handlers.go.md|Registry.RegisterHandlers]] (method: calls) — *RegisterHandlers binds the MFE endpoints to the HTTP ServeMux.*
- [[web-interface/src/mfe/handlers.go.md|handlers.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/mfe/registry.go.md|Registry.List]] (method: calls) — *Sorted deterministically by Layer, Priority, Category, NavTitle, Name, and RegisteredAt.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetAccessHooks]] (method: calls) — *SetAccessHooks wires optional zero-leakage per-request service visibility filtering and ETag scoping.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetOnRegisteredHook]] (method: calls) — *SetOnRegisteredHook registers a callback invoked whenever a service spec is registered.*
- [[web-interface/src/mfe/registry.go.md|registry.go]] (imports)
- [[web-interface/src/postgres_browser/explorer.go.md|explorer.go]] (imports)
- [[web-interface/src/postgres_browser/handler.go.md|RegisterPostgresBrowserRoutes]] (function: calls) — *RegisterPostgresBrowserRoutes maps browser HTTP endpoints and returns the wrapped handler.*
- [[web-interface/src/postgres_browser/handler.go.md|handler.go]] (imports)
- [[web-interface/src/postgres_browser/query_runner.go.md|query_runner.go]] (imports)
- [[web-interface/src/renderer/renderer.go.md|RenderPage]] (function: calls) — *RenderPage parses templates and executes them using context-resolved configuration parameters.*
- [[web-interface/src/renderer/renderer.go.md|renderer.go]] (imports)
- [[web-interface/src/router/auth_routes.go.md|auth_routes.go]] (imports)
- [[web-interface/src/router/autodiscovery.go.md|FilterStaticCategoriesForRequest]] (function: calls) — *FilterStaticCategoriesForRequest prunes auto-discovered categories/pages hidden from caller.*
- [[web-interface/src/router/autodiscovery.go.md|FindStaticPage]] (function: calls) — *FindStaticPage searches for a static page by its route path or legacy alias.*
- [[web-interface/src/router/autodiscovery.go.md|autodiscovery.go]] (imports)
- [[web-interface/src/router/dynamic.go.md|SetIAMManager]] (function: calls) — *SetIAMManager associates the active IAM Manager instance with the router.*
- [[web-interface/src/router/dynamic.go.md|SetMFERegistry]] (function: calls) — *SetMFERegistry associates the active MFE registry instance with the router.*
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (imports)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (imports)
- [[web-interface/src/router/system_routes.go.md|system_routes.go]] (imports)

### 🔌 Consumers (Inbound)
- [[web-interface/src/server/gateway.go.md|BuildMainHTTPHandlerWithIAM]] (function: belongs_to) — *BuildMainHTTPHandlerWithIAM wires the complete HTTP gateway handler with an explicit IAM Manager.*
- [[web-interface/src/server/gateway.go.md|BuildMainHTTPHandler]] (function: belongs_to) — *in-memory/configured IAM manager (preserving backward-compatible 4-arg signature).*
- [[web-interface/src/server/gateway.go.md|IsLoopbackCaller]] (function: belongs_to) — *IsLoopbackCaller returns true when remoteAddr is a loopback, private RFC1918/ULA Docker bridge, or WireGuard/Tailscal...*
- [[web-interface/src/server/gateway.go.md|IsStrictLoopbackCaller]] (function: belongs_to) — *IsStrictLoopbackCaller returns true only when remoteAddr parses to a loopback IP literal.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
