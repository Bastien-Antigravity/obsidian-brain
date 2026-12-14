---
source: safe-socket/src/utils/tls_resolver.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-13T17:14:23.132077+00:00
---

# Mirror: tls_resolver.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/utils/tls_resolver.go`.

> **Essential Process**:
> Resolves default X.509 TLS/mTLS credential paths on the cold path and extracts verified peer identities (CommonName and SPIFFE URI SAN service accounts) from completed TLS handshakes for cryptographic HelloMsg identity binding. Failure Policy: Missing optional auto-discovered files are skipped cleanly; callers fail fast when required TLS credentials are absent.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
