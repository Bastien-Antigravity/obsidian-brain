---
source: web-interface/src/auth/oidc.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T12:48:55.774147+00:00
---

# Mirror: oidc.go

## 📝 Description
Automatically generated mirror for `web-interface/src/auth/oidc.go`.

> **Essential Process**:
> Pure Go stdlib Google OpenID Connect (OIDC) Relying Party implementing OAuth 2.0 Authorization Code Flow with PKCE (S256), HMAC-signed ephemeral state/nonce handshake cookies, cached OIDC discovery & JWKS lookup, and cryptographic RS256 ID token verification. FAILURE POLICY: Fail-Closed — rejects missing/tampered handshake cookies, state/nonce mismatches, expired or improperly signed JWTs, unverified emails, and non-allowlisted users with bounded 5-second upstream HTTP timeouts.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.CompleteLogin]] (method: defines_method) — *RS256 ID token against JWKS, and enforces the email/domain RBAC allowlist.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.StartLogin]] (method: defines_method) — *StartLogin initiates the Google OIDC Authorization Code + PKCE S256 redirect flow.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.VerifyCallbackToken]] (method: defines_method) — *allowlist filtering (allowing IAM directory & pending-access evaluation).*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.getDiscovery]] (method: defines_method)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.getJWKSKey]] (method: defines_method)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.signTxPayload]] (method: defines_method)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.verifyIDToken]] (method: defines_method)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.verifyTxPayload]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[web-interface/src/auth/oidc.go.md|NewOIDCManager]] (function: belongs_to) — *NewOIDCManager constructs a new OIDCManager with a bounded HTTP client and CSPRNG HMAC key.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.CompleteLogin]] (method: belongs_to) — *RS256 ID token against JWKS, and enforces the email/domain RBAC allowlist.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.StartLogin]] (method: belongs_to) — *StartLogin initiates the Google OIDC Authorization Code + PKCE S256 redirect flow.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.VerifyCallbackToken]] (method: belongs_to) — *allowlist filtering (allowing IAM directory & pending-access evaluation).*
- [[web-interface/src/auth/oidc.go.md|OIDCManager.getDiscovery]] (method: belongs_to)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.getJWKSKey]] (method: belongs_to)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.signTxPayload]] (method: belongs_to)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.verifyIDToken]] (method: belongs_to)
- [[web-interface/src/auth/oidc.go.md|OIDCManager.verifyTxPayload]] (method: belongs_to)
- [[web-interface/src/auth/oidc.go.md|OIDCManager]] (struct: belongs_to) — *OIDCManager coordinates Google OIDC discovery, PKCE handshakes, and RS256 verification.*
- [[web-interface/src/auth/oidc.go.md|OIDCManager]] (struct: defines_method) — *OIDCManager coordinates Google OIDC discovery, PKCE handshakes, and RS256 verification.*
- [[web-interface/src/auth/oidc.go.md|SanitizeRedirectPath]] (function: belongs_to) — *SanitizeRedirectPath guarantees a safe relative in-app redirect path.*
- [[web-interface/src/auth/oidc.go.md|VerifiedIdentity]] (struct: belongs_to) — *VerifiedIdentity represents a cryptographically verified and RBAC-authorized Google operator.*
- [[web-interface/src/auth/oidc.go.md|audienceContains]] (function: belongs_to)
- [[web-interface/src/auth/oidc.go.md|idTokenClaims]] (struct: belongs_to)
- [[web-interface/src/auth/oidc.go.md|issuerMatches]] (function: belongs_to)
- [[web-interface/src/auth/oidc.go.md|jwkKey]] (struct: belongs_to)
- [[web-interface/src/auth/oidc.go.md|jwksDocument]] (struct: belongs_to)
- [[web-interface/src/auth/oidc.go.md|jwksMinRefresh]] (constant: belongs_to)
- [[web-interface/src/auth/oidc.go.md|jwtHeader]] (struct: belongs_to)
- [[web-interface/src/auth/oidc.go.md|maxOIDCBodyBytes]] (constant: belongs_to)
- [[web-interface/src/auth/oidc.go.md|oidcCacheTTL]] (constant: belongs_to)
- [[web-interface/src/auth/oidc.go.md|oidcDiscoveryDoc]] (struct: belongs_to)
- [[web-interface/src/auth/oidc.go.md|oidcTxCookieName]] (constant: belongs_to)
- [[web-interface/src/auth/oidc.go.md|oidcTxPayload]] (struct: belongs_to)
- [[web-interface/src/auth/oidc.go.md|oidcTxTTL]] (constant: belongs_to)
- [[web-interface/src/auth/oidc.go.md|parseEmailVerified]] (function: belongs_to)
- [[web-interface/src/auth/oidc.go.md|parseRSAPublicKeyFromJWK]] (function: belongs_to)
- [[web-interface/src/auth/oidc.go.md|randomURLToken]] (function: belongs_to)
- [[web-interface/src/auth/oidc.go.md|resolveCallbackURL]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
