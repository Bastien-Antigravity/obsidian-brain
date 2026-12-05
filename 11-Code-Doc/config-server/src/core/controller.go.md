---
microservice: config-server
type: note
status: active
tags:
- '#service/config-server'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `config-server/src/core/controller.go`.

> **Essential Process**:
> Implements interfaces.ConfigController in src/core, decoupling domain configuration queries, Copy-On-Write mutations, OCC verification, baseline capability merging, and status reporting from the SafeSocket TCP server.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/store/persistence.go.md|persistence.go]] (imports)

### 🔌 Consumers (Inbound)
- [[config-server/src/core/controller.go.md|ConfigController]] (interface: belongs_to) — *Re-export core contracts and models for convenience of downstream callers.*
- [[config-server/src/core/controller.go.md|StatusInfo]] (struct: belongs_to)
- [[config-server/src/grpc_control/service.go.md|service.go]] (imports)
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (imports)
- [[config-server/src/rest/rest_handler.go.md|rest_handler.go]] (imports)
- [[config-server/src/rest/rest_handler_test.go.md|rest_handler_test.go]] (imports)
- [[config-server/src/server/connection.go.md|connection.go]] (imports)
- [[config-server/src/server/controller.go.md|controller.go]] (imports)
- [[config-server/src/telegram/manager.go.md|manager.go]] (imports)
- [[config-server/src/telegram/manager_test.go.md|manager_test.go]] (imports)
<!-- SYNC:END -->
