---
microservice: distributed-config
type: note
status: active
tags:
- '#service/distributed-config'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `distributed-config/cmd/config-tool/main.go`.

> **Essential Process**:
> Fleet administrative utility for RSA-2048 keypair generation (legacy or per-service), plaintext token encryption into canonical ENC(...) format, and X.509 mTLS issuance.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/cmd/config-tool/tlsgen.go.md|handleTLSGen]] (function: calls)
- [[distributed-config/cmd/config-tool/tlsgen.go.md|tlsgen.go]] (same_package)
- [[distributed-config/src/secret/crypto.go.md|Encrypt]] (function: calls) — *Returns ENC(base64(ciphertext))*
- [[distributed-config/src/secret/crypto.go.md|crypto.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/cmd/config-tool/main.go.md|generateRSAKeyPair]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/main.go.md|handleEncrypt]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/main.go.md|handleKeygen]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/main.go.md|main]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/main.go.md|printUsage]] (function: belongs_to)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|tlsgen_test.go]] (calls)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|tlsgen_test.go]] (same_package)
<!-- SYNC:END -->
