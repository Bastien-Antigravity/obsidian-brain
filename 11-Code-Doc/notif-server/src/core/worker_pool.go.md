---
source: notif-server/src/core/worker_pool.go
workspace: notif-server
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:56:44.024150
---

# Mirror: worker_pool.go

## 📝 Description
Automatically generated mirror for `notif-server/src/core/worker_pool.go`.

> **Essential Process**:
> Manages asynchronous ingestion (Notify / SendRaw), tag/level/default routing, isolated sequential per-provider worker queues, and fallback alert dispatch. Failure Policy: Tracked Drop-Newest + WARNING on queue saturation; bounded dispatch timeout per attempt with sequential fallback to DefaultTag on error.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
