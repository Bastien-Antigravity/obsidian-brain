---
source: web-interface/src/router/security_routes.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:46.346763
---

# Mirror: security_routes.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/security_routes.go`.

> **Essential Process**:
> Stateless zero-storage HTTP JSON endpoint (/api/v1/security/crypto) for volatile RSA-OAEP SHA-256 secret encryption, optional private-key round-trip verification, decryption, and ephemeral test keypair generation. FAILURE POLICY: Fail-Fast — enforces POST method, authenticated session (when sessionManager is wired), 64 KiB payload cap, strict no-store cache headers, and zero logging of keys, plaintext, or ciphertext. Never persists anything to disk, DB, or memory.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
