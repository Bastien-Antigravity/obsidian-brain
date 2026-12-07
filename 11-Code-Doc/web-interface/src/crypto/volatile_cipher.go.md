---
source: web-interface/src/crypto/volatile_cipher.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:45.778032
---

# Mirror: volatile_cipher.go

## 📝 Description
Automatically generated mirror for `web-interface/src/crypto/volatile_cipher.go`.

> **Essential Process**:
> Stateless, zero-storage RSA-OAEP SHA-256 volatile cipher helper producing ENC(<base64>) secrets 100% wire-compatible with distributed-config/src/secret. Accepts volatile PEM keys per invocation, retains zero caches, performs zero disk or environment I/O, and scrubs temporary sensitive byte slices before return. FAILURE POLICY: Fail-Fast — returns explicit errors on malformed PEM keys, empty/oversized payloads, unsupported RSA key sizes, or decryption mismatches without logging key material or plaintext.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
