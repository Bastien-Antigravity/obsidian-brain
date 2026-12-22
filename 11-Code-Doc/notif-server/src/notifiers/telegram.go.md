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
Automatically generated mirror for `notif-server/src/notifiers/telegram.go`.

> **Essential Process**:
> Implements the Telegram notification sender. Handles authentication with the Telegram Bot API and executes message delivery. Dispatches operational and delivery messages through the ecosystem Universal Logger. Failure Policy: Retry-Backoff (3 attempts with 8s HTTP timeout); redact bot token on all transport errors.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->
