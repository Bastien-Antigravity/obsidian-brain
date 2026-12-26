---
source: web-interface/src/auth/rbac.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T12:48:55.826882+00:00
---

# Mirror: rbac.go

## 📝 Description
Automatically generated mirror for `web-interface/src/auth/rbac.go`.

> **Essential Process**:
> Role-Based Access Control (RBAC), dynamic group/user IAM enforcement, live session epoch revocation, and RFC 6238 TOTP Step-Up MFA ("Sudo Mode") middleware for web-interface routes and reverse proxies. FAILURE POLICY: Fail-Closed — revoked/disabled users are immediately signed out (401/redirect), unauthorized resources return HTTP 403 Forbidden, and 2FA-gated menus/actions lacking an active step-up window return HTTP 428 Precondition Required (JSON) or render the inline Step-Up Gate (HTML).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[web-interface/src/auth/rbac.go.md|EnforceIAMMiddleware]] (function: belongs_to) — *Brain-scope isolation, and RFC 6238 TOTP Step-Up MFA ("Sudo Mode") on all protected routes.*
- [[web-interface/src/auth/rbac.go.md|EnforceRBACMiddleware]] (function: belongs_to) — *and state-mutating routes while preserving full read access for viewer sessions.*
- [[web-interface/src/auth/rbac.go.md|EvaluateSessionResource]] (function: belongs_to) — *EvaluateSessionResource evaluates effective IAM access for the current HTTP session.*
- [[web-interface/src/auth/rbac.go.md|IsAdminOnlyRoute]] (function: belongs_to) — *IsAdminOnlyRoute reports whether the given HTTP method and path require RoleAdmin.*
- [[web-interface/src/auth/rbac.go.md|IsSessionIAMAdmin]] (function: belongs_to) — *IsSessionIAMAdmin reports whether the active session holds IAM Admin privileges.*
- [[web-interface/src/auth/rbac.go.md|IsSessionMFAElevated]] (function: belongs_to) — *IsSessionMFAElevated reports whether the current session holds a non-expired TOTP step-up window.*
- [[web-interface/src/auth/rbac.go.md|ServiceMetaLookup]] (struct: belongs_to) — *ServiceMetaLookup resolves runtime Layer, BrainID, and RequiresAuth for a microservice key.*
- [[web-interface/src/auth/rbac.go.md|SessionIAMUserID]] (function: belongs_to) — *SessionIAMUserID returns the IAM user identifier associated with an active session.*
- [[web-interface/src/auth/rbac.go.md|SessionIsBreakGlass]] (function: belongs_to) — *or a legacy admin session without an explicit IAM user record.*
- [[web-interface/src/auth/rbac.go.md|SessionKeyIAMUserID]] (constant: belongs_to)
- [[web-interface/src/auth/rbac.go.md|SessionKeyMFAVerifiedExp]] (constant: belongs_to)
- [[web-interface/src/auth/rbac.go.md|SessionKeyPendingTOTP]] (constant: belongs_to)
- [[web-interface/src/auth/rbac.go.md|SessionKeySessionEpoch]] (constant: belongs_to)
- [[web-interface/src/auth/rbac.go.md|SessionMFAVerifiedUntil]] (function: belongs_to) — *SessionMFAVerifiedUntil returns the UTC unix timestamp when the active 15m Step-Up window expires.*
- [[web-interface/src/auth/rbac.go.md|SessionRole]] (function: belongs_to) — *backward compatibility with legacy single-role sessions.*
- [[web-interface/src/auth/rbac.go.md|StaticPageLookup]] (struct: belongs_to) — *StaticPageLookup maps a request path (including legacy aliases) to canonical (catID, pageID).*
- [[web-interface/src/auth/rbac.go.md|StepUpGateRenderer]] (struct: belongs_to) — *StepUpGateRenderer renders the HTML Step-Up TOTP / Guided Enrollment page for browser navigations.*
- [[web-interface/src/auth/rbac.go.md|buildServiceMeta]] (function: belongs_to)
- [[web-interface/src/auth/rbac.go.md|isJSONOrPartialRequest]] (function: belongs_to)
- [[web-interface/src/auth/rbac.go.md|resolveRouteRequirement]] (function: belongs_to)
- [[web-interface/src/auth/rbac.go.md|routeRequirement]] (struct: belongs_to)
- [[web-interface/src/auth/rbac.go.md|writeForbidden]] (function: belongs_to)
- [[web-interface/src/auth/rbac.go.md|writeSessionRevoked]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
