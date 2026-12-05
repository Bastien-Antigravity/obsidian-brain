---
microservice: watchdog-agent
type: note
status: active
tags:
- '#service/watchdog-agent'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `watchdog-agent/src/core/controller.go`.

> **Essential Process**:
> Concrete implementation of interfaces.WatchdogController. Aggregates live process tree statuses, evaluates database/RAG connection liveness concurrently, and triggers graceful or forced child process group restarts.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[watchdog-agent/src/core/controller.go.md|ServiceStatus]] (struct: belongs_to)
- [[watchdog-agent/src/core/controller.go.md|WatchdogController]] (interface: belongs_to) — *Re-export core contracts and models for convenience of external callers.*
- [[watchdog-agent/src/core/controller.go.md|WatchdogStatusInfo]] (struct: belongs_to)
- [[watchdog-agent/src/rest/rest_handler.go.md|rest_handler.go]] (imports)
- [[watchdog-agent/src/rest/rest_handler_test.go.md|rest_handler_test.go]] (imports)
- [[watchdog-agent/src/server/controller.go.md|controller.go]] (imports)
- [[watchdog-agent/src/telegram/manager.go.md|manager.go]] (imports)
<!-- SYNC:END -->
