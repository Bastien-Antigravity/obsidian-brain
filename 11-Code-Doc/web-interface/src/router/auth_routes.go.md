---
source: web-interface/src/router/auth_routes.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:18.937089
---

# Mirror: auth_routes.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/auth_routes.go`.

> **Essential Process**:
> Handles operator session authentication via Google OIDC + PKCE (/auth/google/*), localhost break-glass credential verification (/login-post, /logout), dynamic toolbox capability resolution endpoints (/api/v1/toolbox/*), and authenticated OpenMFE host shell rendering (/mfe/<service>). Failure Policy: Fail-Closed RBAC allowlist & constant-time verification; reject open redirects [WI-07] and remote break-glass password attempts when OIDC is enabled.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/auth/oidc.go.md|NewOIDCManager]] (function: calls) — *NewOIDCManager constructs a new OIDCManager with a bounded HTTP client and CSPRNG HMAC key.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.CompleteLogin]] (method: calls) — *RS256 ID token against JWKS, and enforces the email/domain RBAC allowlist.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.StartLogin]] (method: calls) — *StartLogin initiates the Google OIDC Authorization Code + PKCE S256 redirect flow.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.VerifyCallbackToken]] (method: calls) — *allowlist filtering (allowing IAM directory & pending-access evaluation).*
- [[web-interface/src/auth/oidc.go.md|SanitizeRedirectPath]] (function: calls) — *SanitizeRedirectPath guarantees a safe relative in-app redirect path.*
- [[web-interface/src/auth/oidc.go.md|oidc.go]] (imports)
- [[web-interface/src/auth/rbac.go.md|rbac.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/renderer/renderer.go.md|RenderPageWithMetadata]] (function: calls) — *RenderPageWithMetadata renders a page with category, title, subtitle, icon, and navigation categories.*
- [[web-interface/src/renderer/renderer.go.md|RenderPage]] (function: calls) — *RenderPage parses templates and executes them using context-resolved configuration parameters.*
- [[web-interface/src/renderer/renderer.go.md|renderer.go]] (imports)
- [[web-interface/src/router/dynamic.go.md|GetIAMManager]] (function: calls) — *GetIAMManager returns the active IAM Manager instance, if set.*
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: calls) — *GetMFERegistry returns the active MFE registry instance, if set.*
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/src/router/auth_routes.go.md|SetOIDCManager]] (function: belongs_to) — *SetOIDCManager replaces the active OIDCManager instance (used by integration tests).*
- [[web-interface/src/router/auth_routes.go.md|buildLoginViewData]] (function: belongs_to)
- [[web-interface/src/router/auth_routes.go.md|extractClientIP]] (function: belongs_to)
- [[web-interface/src/router/auth_routes.go.md|registerAuthAndToolboxRoutes]] (function: belongs_to)
- [[web-interface/src/router/auth_routes.go.md|resolveMFEHeaderMetadata]] (function: belongs_to) — *from the OpenMFE registry for the page header, falling back cleanly to the route slug.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
