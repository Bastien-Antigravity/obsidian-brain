---
source: sandbox-testing/02-Scenarios/go/phase2_hardening_test.go
workspace: sandbox-testing
type: code-mirror
status: auto-generated
last_sync: 2026-12-03T16:25:20.856639
---

# Mirror: phase2_hardening_test.go

## 📝 Description
Automatically generated mirror for `sandbox-testing/02-Scenarios/go/phase2_hardening_test.go`.

> **Essential Process**:
> Cross-repository Phase 2 hardening scenarios verifying: 1. SafeSocket fails closed with safesocket.ErrFrameTooLarge on oversized frames. 2. NetworkManager & ManagedConnection (MaxRetries=-1, Jitter=0.2) fail fast on disconnected Write(), execute background retries with 3-strike capability resolution, and deliver payloads once recovered. 3. Watchdog supervisor transitions crash-looping daemons to half-open recovery probes while preserving manual PauseService isolation.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
