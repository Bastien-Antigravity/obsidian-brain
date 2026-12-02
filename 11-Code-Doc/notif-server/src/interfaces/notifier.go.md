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
Automatically generated mirror for `notif-server/src/interfaces/notifier.go`.

> **Essential Process**:
> Defines the core Notifier ingestion and configuration interfaces for notif-server. Supports both structured NotifMessage and packed Cap'n Proto binary ingestion.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[notif-server/src/core/facade.go.md|facade.go]] (imports)
- [[notif-server/src/core/notifier.go.md|notifier.go]] (imports)
- [[notif-server/src/interfaces/notifier.go.md|ConfigurableNotifier]] (interface: belongs_to) — *ConfigurableNotifier defines a notifier that can reload its sender configuration.*
- [[notif-server/src/interfaces/notifier.go.md|Notifier]] (interface: belongs_to) — *Notifier defines the interface for a notification service capable of queuing alerts.*
- [[notif-server/src/server/timeout_test.go.md|timeout_test.go]] (imports)
<!-- SYNC:END -->
