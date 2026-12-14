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
Automatically generated mirror for `distributed-config/src/secret/crypto.go`.

> **Essential Process**:
> Cryptographic subsystem handling RSA-OAEP secret encryption and decryption, supporting inline ENC(...) token extraction across configurations.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[distributed-config/cmd/config-tool/main.go.md|main.go]] (calls)
- [[distributed-config/cmd/config-tool/main.go.md|main.go]] (imports)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|tlsgen_test.go]] (calls)
- [[distributed-config/cmd/config-tool/tlsgen_test.go.md|tlsgen_test.go]] (imports)
- [[distributed-config/distributed_config.go.md|distributed_config.go]] (imports)
- [[distributed-config/src/secret/crypto.go.md|Decrypt]] (function: belongs_to) — *It expects the format ENC(base64_ciphertext).*
- [[distributed-config/src/secret/crypto.go.md|Encrypt]] (function: belongs_to) — *Returns ENC(base64(ciphertext))*
- [[distributed-config/src/secret/crypto.go.md|ProcessConfigSecrets]] (function: belongs_to) — *Fails fast if any ENC(...) token is present and the key is missing or decryption fails.*
- [[distributed-config/src/secret/crypto.go.md|ResetKeyCache]] (function: belongs_to) — *ResetKeyCache clears all in-memory memoized RSA private keys and default service identity.*
- [[distributed-config/src/secret/crypto.go.md|decryptWithKey]] (function: belongs_to)
- [[distributed-config/src/secret/crypto.go.md|getPrivateKey]] (function: belongs_to)
- [[distributed-config/src/secret/crypto.go.md|parsePrivateKeyPEM]] (function: belongs_to)
- [[distributed-config/src/secret/crypto_test.go.md|crypto_test.go]] (calls)
- [[distributed-config/src/secret/crypto_test.go.md|crypto_test.go]] (same_package)
<!-- SYNC:END -->
