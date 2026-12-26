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
> Validates cold-path TLS enforcement policies and extracts verified peer X.509 identities (CommonName and SPIFFE URI SAN service accounts) from completed TLS handshakes for cryptographic HelloMsg identity binding. Failure Policy: Fail-fast on unknown TLS policy strings; TLS credential file paths are injected strictly via SocketConfig (zero hidden env-var or host-path fallbacks at Tier 0).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (imports)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (calls)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (imports)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|ExtractVerifiedCertIdentities]] (function: belongs_to) — *service account identifiers (spiffe://.../sa/<service>/...) from the verified leaf peer cert.*
- [[safe-socket/src/utils/tls_resolver.go.md|FileExists]] (function: belongs_to) — *FileExists reports whether path resolves to an existing regular (non-directory) file on disk.*
- [[safe-socket/src/utils/tls_resolver.go.md|MatchesVerifiedIdentity]] (function: belongs_to) — *certificate identity after normalizing '-' and '_' separators.*
- [[safe-socket/src/utils/tls_resolver.go.md|NormalizeServiceSlug]] (function: belongs_to) — *NormalizeServiceSlug converts a service identity into its canonical lowercase hyphenated slug.*
- [[safe-socket/src/utils/tls_resolver.go.md|NormalizeTLSMode]] (function: belongs_to) — *for parity with microservice-toolbox.*
- [[safe-socket/src/utils/tls_resolver.go.md|ValidateTLSMode]] (function: belongs_to) — *(empty defaults to "auto").*
- [[safe-socket/src/utils/tls_resolver.go.md|extractSPIFFEServiceAccount]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
