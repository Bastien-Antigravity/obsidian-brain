---
microservice: notif-server
type: note
status: active
tags:
- '#service/notif-server'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `notif-server/src/server/server.go`.

> **Essential Process**:
> Initializes and manages the dual-protocol notification server (TCP Cap'n Proto & gRPC Protobuf). Coordinates listener lifecycle, active client tracking, and deterministic teardown with the Notifier core. Failure Policy: Fail-Fast on listener bind failure; graceful connection close and WaitGroup synchronization on Stop().

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->
