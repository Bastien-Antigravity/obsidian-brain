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
Automatically generated mirror for `notif-server/src/interfaces/notif_sender.go`.

> **Essential Process**:
> Defines the standard interface for notification senders (e.g., Telegram, Discord, Matrix, Gmail). Ensures that all notification platforms implement a unified, context-bounded dispatch method.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[notif-server/src/interfaces/notif_sender.go.md|NotifSender]] (interface: belongs_to) — *NotifSender defines the contract implemented by every outbound notification driver.*
<!-- SYNC:END -->
