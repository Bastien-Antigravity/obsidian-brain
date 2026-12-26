---
source: web-interface/src/server/iam_integration_test.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T12:57:13.365917+00:00
---

# Mirror: iam_integration_test.go

## 📝 Description
Automatically generated mirror for `web-interface/src/server/iam_integration_test.go`.

> **Essential Process**:
> End-to-end Zone-1 HTTP integration test suite exercising web-interface IAM enforcement, zero-leakage filtering (/api/v1/services with user-scoped ETag, /api/v1/navigation/static live page auto-discovery, /mfe/<svc>, /api/mfe/<svc>), hybrid login + pending OIDC queue, full RFC 6238 TOTP Step-Up enrollment & Lock Now lifecycle, instant session_epoch revocation, and PostgresBrowser web_iam schema isolation.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/mfe/handlers.go.md|handlers.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|NewRegistry]] (function: calls) — *NewRegistry instantiates a new Registry, loading existing services from disk.*
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/mfe/registry.go.md|Registry.Register]] (method: calls) — *Register adds or updates a microfrontend service in the registry with automatic deduplication.*
- [[web-interface/src/mfe/registry.go.md|registry.go]] (imports)
- [[web-interface/src/router/auth_routes.go.md|auth_routes.go]] (imports)
- [[web-interface/src/router/autodiscovery.go.md|FindStaticPage]] (function: calls) — *FindStaticPage searches for a static page by its route path or legacy alias.*
- [[web-interface/src/router/autodiscovery.go.md|InitAutoDiscovery]] (function: calls) — *InitAutoDiscovery scans the filesystem for static pages and compiles the navigation catalog.*
- [[web-interface/src/router/autodiscovery.go.md|autodiscovery.go]] (imports)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (imports)
- [[web-interface/src/router/iam_routes.go.md|iam_routes.go]] (imports)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (imports)
- [[web-interface/src/router/system_routes.go.md|system_routes.go]] (imports)
- [[web-interface/src/server/gateway.go.md|BuildMainHTTPHandlerWithIAM]] (function: calls) — *BuildMainHTTPHandlerWithIAM wires the complete HTTP gateway handler with an explicit IAM Manager.*
- [[web-interface/src/server/gateway.go.md|gateway.go]] (imports)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Close]] (method: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Critical]] (method: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Debug]] (method: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Error]] (method: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Info]] (method: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Logon]] (method: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Logout]] (method: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[web-interface/src/server/iam_integration_test.go.md|TestIAM_ZeroLeakageStepUpTOTPAndLiveRevocation]] (function: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Close]] (method: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Critical]] (method: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Debug]] (method: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Error]] (method: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Info]] (method: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Logon]] (method: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Logout]] (method: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Warning]] (method: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger]] (struct: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger]] (struct: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|loginLocalSession]] (function: belongs_to)
- [[web-interface/src/server/iam_integration_test.go.md|mergeCookies]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
