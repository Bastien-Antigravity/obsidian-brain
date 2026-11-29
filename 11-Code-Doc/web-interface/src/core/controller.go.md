---
microservice: web-interface
type: note
status: active
tags:
- '#service/web-interface'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `web-interface/src/core/controller.go`.

> **Essential Process**:
> Implements the centralized system control interface for the web-interface microservice. Exposes health monitoring and TCP database availability checks.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/core/controller.go.md|Controller.CheckDatabase]] (method: defines_method)
- [[web-interface/src/core/controller.go.md|Controller.GetStatus]] (method: defines_method)
- [[web-interface/src/logclient/log_service.pb.go.md|ContractsResponse.GetVersion]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (calls)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (imports)
- [[web-interface/src/core/controller.go.md|Controller.CheckDatabase]] (method: belongs_to)
- [[web-interface/src/core/controller.go.md|Controller.GetStatus]] (method: belongs_to)
- [[web-interface/src/core/controller.go.md|Controller]] (struct: belongs_to)
- [[web-interface/src/core/controller.go.md|Controller]] (struct: defines_method)
- [[web-interface/src/core/controller.go.md|NewController]] (function: belongs_to) — *NewController creates a new Controller instance with dynamic config support.*
- [[web-interface/src/core/controller.go.md|StatusInfo]] (struct: belongs_to) — *StatusInfo represents the service health and runtime statistics.*
- [[web-interface/src/core/controller.go.md|WebController]] (interface: belongs_to)
- [[web-interface/src/telegram/manager.go.md|manager.go]] (calls)
- [[web-interface/src/telegram/manager.go.md|manager.go]] (imports)
<!-- SYNC:END -->
