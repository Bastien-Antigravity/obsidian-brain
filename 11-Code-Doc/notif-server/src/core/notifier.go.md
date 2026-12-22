---
microservice: 08-Squad-Agent
type: note
status: active
tags:
- '#service/08-Squad-Agent'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `notif-server/src/core/notifier.go`.

> **Essential Process**:
> Core Notifier engine lifecycle, state container, and live health telemetry accessors for notif-server. Coordinates configuration binding, graceful worker drain on Stop(), and per-provider health snapshots. Failure Policy: Fail-Fast on shutdown ingestion; deterministic WaitGroup drain of NotifChan and per-provider sequential queues on Stop().

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->
