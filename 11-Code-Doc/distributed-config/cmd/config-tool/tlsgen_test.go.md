---
source: distributed-config/cmd/config-tool/tlsgen_test.go
workspace: distributed-config
type: code-mirror
status: auto-generated
last_sync: 2026-11-23 20:26:00.776578
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: tlsgen_test.go

## 📝 Description
Automatically generated mirror for `distributed-config/cmd/config-tool/tlsgen_test.go`.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/cmd/config-tool/main.go.md|generateRSAKeyPair]] (function: calls)
- [[distributed-config/cmd/config-tool/main.go.md|main.go]] (same_package)
- [[distributed-config/cmd/config-tool/tlsgen.go.md|generateFleetCA]] (function: calls)
- [[distributed-config/cmd/config-tool/tlsgen.go.md|generateServiceCert]] (function: calls)
- [[distributed-config/cmd/config-tool/tlsgen.go.md|tlsgen.go]] (same_package)
- [[distributed-config/src/secret/crypto.go.md|Decrypt]] (function: calls) — *It expects the format ENC(base64_ciphertext).*
- [[distributed-config/src/secret/crypto.go.md|Encrypt]] (function: calls) — *Returns ENC(base64(ciphertext))*
- [[distributed-config/src/secret/crypto.go.md|ResetKeyCache]] (function: calls) — *ResetKeyCache clears all in-memory memoized RSA private keys and default service identity.*
- [[distributed-config/src/secret/crypto.go.md|crypto.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|TestKeygen_PermissionsAndRoundTrip]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|TestTLSGen_CAAndServiceLeafChain]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|TestTLSGen_ValidateServiceName]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|mustReadCert]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|mustReadRSAPrivateKey]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
