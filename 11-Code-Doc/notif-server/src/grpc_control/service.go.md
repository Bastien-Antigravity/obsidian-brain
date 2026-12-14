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
Automatically generated mirror for `notif-server/src/grpc_control/service.go`.

> **Essential Process**:
> Provides gRPC management control service for dynamic notification provider configuration, secret masking, and health reporting.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/controller.go.md|controller.go]] (imports)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.AddProvider]] (method: defines_method)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.GetAlertingConfig]] (method: defines_method) — *GetAlertingConfig returns the entire configuration state as a map of sections.*
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.GetStatus]] (method: defines_method)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.GetSupportedTypes]] (method: defines_method)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.ListNotifiers]] (method: defines_method)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.ReloadConfig]] (method: defines_method)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.RemoveProvider]] (method: defines_method)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.SendTestNotification]] (method: defines_method)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.SetAlertingConfig]] (method: defines_method)
- [[notif-server/src/sanitizer/sanitizer.go.md|IsPublicField]] (function: calls) — *Uses a deny-by-default allowlist: any unknown field, ENC(...) value, or embedded secret URL returns false.*
- [[notif-server/src/sanitizer/sanitizer.go.md|sanitizer.go]] (imports)

### 🔌 Consumers (Inbound)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.AddProvider]] (method: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.GetAlertingConfig]] (method: belongs_to) — *GetAlertingConfig returns the entire configuration state as a map of sections.*
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.GetStatus]] (method: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.GetSupportedTypes]] (method: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.ListNotifiers]] (method: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.ReloadConfig]] (method: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.RemoveProvider]] (method: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.SendTestNotification]] (method: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl.SetAlertingConfig]] (method: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl]] (struct: belongs_to)
- [[notif-server/src/grpc_control/service.go.md|ControlServiceImpl]] (struct: defines_method)
- [[notif-server/src/grpc_control/service.go.md|NewControlService]] (function: belongs_to)
- [[notif-server/src/rest/contracts.go.md|contracts.go]] (imports)
- [[notif-server/src/rest/rest_handler.go.md|rest_handler.go]] (calls)
- [[notif-server/src/rest/rest_handler.go.md|rest_handler.go]] (imports)
- [[notif-server/src/server/server.go.md|server.go]] (calls)
- [[notif-server/src/server/server.go.md|server.go]] (imports)
<!-- SYNC:END -->
