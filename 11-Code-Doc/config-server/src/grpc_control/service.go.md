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
Automatically generated mirror for `config-server/src/grpc_control/service.go`.

> **Essential Process**:
> Implements ConfigControlServiceServer gRPC methods, translating Protobuf RPC requests into core.ConfigController invocations.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/core/controller.go.md|controller.go]] (imports)
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.DeleteConfig]] (method: defines_method) — *DeleteConfig removes a configuration key atomically and triggers FULL_REFRESH broadcast*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.GetConfig]] (method: defines_method) — *GetConfig returns a specific configuration value*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.GetStatus]] (method: defines_method) — *GetStatus returns server health and metadata*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.ListConfig]] (method: defines_method) — *ListConfig returns the entire configuration state as JSON*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.PersistConfig]] (method: defines_method) — *PersistConfig commits the current memory state synchronously to disk*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.ReloadConfig]] (method: defines_method) — *ReloadConfig reloads configuration from the base YAML*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.SetConfig]] (method: defines_method) — *SetConfig updates a configuration value atomically (supporting optional OCC via expected_version)*
- [[config-server/src/grpc_control/service_test.go.md|mockConfigController.SetConfigWithOCC]] (method: calls)
- [[config-server/src/grpc_control/service_test.go.md|mockLogger.Debug]] (method: calls)
- [[config-server/src/grpc_control/service_test.go.md|mockLogger.Info]] (method: calls)
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (same_package)
<<<<<<< HEAD
- [[config-server/src/helpers/config_updates.go.md|RedactValue]] (function: calls)
=======
- [[config-server/src/helpers/config_updates.go.md|RedactValue]] (function: calls) — *passwords, secrets, API keys) before writing audit or debug logs.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[config-server/src/helpers/config_updates_test.go.md|config_updates_test.go]] (imports)
- [[config-server/src/store/persistence.go.md|persistence.go]] (imports)

### 🔌 Consumers (Inbound)
- [[config-server/cmd/config-server/main.go.md|main.go]] (imports)
- [[config-server/src/grpc_control/grpc_service.go.md|grpc_service.go]] (calls)
- [[config-server/src/grpc_control/grpc_service.go.md|grpc_service.go]] (same_package)
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.DeleteConfig]] (method: belongs_to) — *DeleteConfig removes a configuration key atomically and triggers FULL_REFRESH broadcast*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.GetConfig]] (method: belongs_to) — *GetConfig returns a specific configuration value*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.GetStatus]] (method: belongs_to) — *GetStatus returns server health and metadata*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.ListConfig]] (method: belongs_to) — *ListConfig returns the entire configuration state as JSON*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.PersistConfig]] (method: belongs_to) — *PersistConfig commits the current memory state synchronously to disk*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.ReloadConfig]] (method: belongs_to) — *ReloadConfig reloads configuration from the base YAML*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl.SetConfig]] (method: belongs_to) — *SetConfig updates a configuration value atomically (supporting optional OCC via expected_version)*
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl]] (struct: belongs_to)
- [[config-server/src/grpc_control/service.go.md|ControlServiceImpl]] (struct: defines_method)
- [[config-server/src/grpc_control/service.go.md|NewControlService]] (function: belongs_to) — *NewControlService creates a new ControlServiceImpl instance*
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (calls)
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (same_package)
- [[config-server/src/rest/contracts.go.md|contracts.go]] (imports)
<!-- SYNC:END -->
