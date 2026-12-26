---
source: web-interface/src/router/iam_routes.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T12:51:29.559579+00:00
---

# Mirror: iam_routes.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/iam_routes.go`.

> **Essential Process**:
> Registers the /AccessControl IAM management console route, self-service RFC 6238 TOTP Step-Up MFA enrollment/verification/lock endpoints (/api/v1/iam/me, /api/v1/iam/mfa/*), and IAM Administrator CRUD, dynamic resource catalog, effective-rights simulator, UTC audit log, and JSON policy export/import APIs. FAILURE POLICY: Fail-Closed — all admin endpoints verify authenticated IAM Admin sessions (enforced upstream with TOTP Step-Up), enforce bounded 1 MiB request bodies, and emit no-store cache headers on every JSON response.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/auth/oidc.go.md|oidc.go]] (imports)
- [[web-interface/src/auth/rbac.go.md|IsSessionIAMAdmin]] (function: calls) — *IsSessionIAMAdmin reports whether the active session holds IAM Admin privileges.*
- [[web-interface/src/auth/rbac.go.md|IsSessionMFAElevated]] (function: calls) — *IsSessionMFAElevated reports whether the current session holds a non-expired TOTP step-up window.*
- [[web-interface/src/auth/rbac.go.md|SessionIAMUserID]] (function: calls) — *SessionIAMUserID returns the IAM user identifier associated with an active session.*
- [[web-interface/src/auth/rbac.go.md|SessionIsBreakGlass]] (function: calls) — *or a legacy admin session without an explicit IAM user record.*
- [[web-interface/src/auth/rbac.go.md|SessionMFAVerifiedUntil]] (function: calls) — *SessionMFAVerifiedUntil returns the UTC unix timestamp when the active 15m Step-Up window expires.*
- [[web-interface/src/auth/rbac.go.md|SessionRole]] (function: calls) — *backward compatibility with legacy single-role sessions.*
- [[web-interface/src/auth/rbac.go.md|rbac.go]] (imports)
- [[web-interface/src/mfe/handlers.go.md|handlers.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/mfe/registry.go.md|Registry.List]] (method: calls) — *Sorted deterministically by Layer, Priority, Category, NavTitle, Name, and RegisteredAt.*
- [[web-interface/src/mfe/registry.go.md|registry.go]] (imports)
- [[web-interface/src/renderer/renderer.go.md|RenderPage]] (function: calls) — *RenderPage parses templates and executes them using context-resolved configuration parameters.*
- [[web-interface/src/renderer/renderer.go.md|renderer.go]] (imports)
- [[web-interface/src/router/auth_routes.go.md|auth_routes.go]] (same_package)
- [[web-interface/src/router/auth_routes.go.md|extractClientIP]] (function: calls)
- [[web-interface/src/router/autodiscovery.go.md|ForceRefreshAutoDiscovery]] (function: calls) — *ForceRefreshAutoDiscovery immediately re-scans web/pages and syncs IAM resource tracking.*
- [[web-interface/src/router/autodiscovery.go.md|GetStaticCategories]] (function: calls) — *GetStaticCategories returns a thread-safe deep copy of all discovered static categories.*
- [[web-interface/src/router/autodiscovery.go.md|autodiscovery.go]] (same_package)
- [[web-interface/src/router/dynamic.go.md|GetIAMManager]] (function: calls) — *GetIAMManager returns the active IAM Manager instance, if set.*
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: calls) — *GetMFERegistry returns the active MFE registry instance, if set.*
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)
- [[web-interface/src/router/mcp_brain_routes.go.md|collectEnrichedBrainsCatalog]] (function: calls)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/src/router/iam_routes.go.md|BuildLiveResourceTree]] (function: belongs_to) — *Layers (L1..L5) & Microservices for the /AccessControl matrix and simulator.*
- [[web-interface/src/router/iam_routes.go.md|maxIAMBodyBytes]] (constant: belongs_to)
- [[web-interface/src/router/iam_routes.go.md|registerIAMRoutes]] (function: belongs_to)
- [[web-interface/src/router/iam_routes.go.md|resolveSessionActor]] (function: belongs_to)
- [[web-interface/src/router/iam_routes.go.md|simRow]] (struct: belongs_to)
- [[web-interface/src/router/iam_routes.go.md|writeIAMError]] (function: belongs_to)
- [[web-interface/src/router/iam_routes.go.md|writeIAMJSON]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
