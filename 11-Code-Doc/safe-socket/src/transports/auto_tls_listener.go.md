---
source: safe-socket/src/transports/auto_tls_listener.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-13T17:16:00.755049+00:00
---

# Mirror: auto_tls_listener.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/transports/auto_tls_listener.go`.

> **Essential Process**:
> Implements AutoTLSListener for dual-mode SafeSocket servers ("auto-hello") capable of accepting same-machine plaintext tcp-hello connections and remote mTLS tls-hello connections simultaneously on a single TCP port via 1-byte TLS ClientHello (0x16) wire peeking. Failure Policy: Fail-fast on invalid/missing required TLS certificates at bind time; reject non-local plaintext callers and invalid mTLS handshakes per-conn.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
