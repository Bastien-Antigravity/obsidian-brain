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
- [[web-interface/src/core/controller.go.md|Controller.CheckDatabase]] (method: defines_method) — *CheckDatabase checks database availability dynamically by querying the current appConfig.*
- [[web-interface/src/core/controller.go.md|Controller.GetStatus]] (method: defines_method) — *GetStatus returns metadata about the web-interface runtime.*
- [[web-interface/src/logclient/log_service.pb.go.md|ContractsResponse.GetVersion]] (method: calls)

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (calls)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (imports)
- [[web-interface/src/core/controller.go.md|Controller.CheckDatabase]] (method: belongs_to) — *CheckDatabase checks database availability dynamically by querying the current appConfig.*
- [[web-interface/src/core/controller.go.md|Controller.GetStatus]] (method: belongs_to) — *GetStatus returns metadata about the web-interface runtime.*
- [[web-interface/src/core/controller.go.md|Controller]] (struct: belongs_to) — *Controller implements the WebController interface.*
- [[web-interface/src/core/controller.go.md|Controller]] (struct: defines_method) — *Controller implements the WebController interface.*
- [[web-interface/src/core/controller.go.md|NewController]] (function: belongs_to) — *NewController creates a new Controller instance with dynamic config support.*
<<<<<<< HEAD
- [[web-interface/src/core/controller.go.md|StatusInfo]] (struct: belongs_to) — *StatusInfo aliases models.StatusInfo for backward compatibility.*
- [[web-interface/src/core/controller.go.md|WebController]] (interface: belongs_to) — *WebController aliases interfaces.WebController for backward compatibility.*
=======
- [[web-interface/src/core/controller.go.md|StatusInfo]] (struct: belongs_to) — *StatusInfo represents the service health and runtime statistics.*
- [[web-interface/src/core/controller.go.md|WebController]] (interface: belongs_to) — *WebController defines the unified interface for web interface management.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[web-interface/src/telegram/manager.go.md|manager.go]] (calls)
- [[web-interface/src/telegram/manager.go.md|manager.go]] (imports)
<!-- SYNC:END -->
