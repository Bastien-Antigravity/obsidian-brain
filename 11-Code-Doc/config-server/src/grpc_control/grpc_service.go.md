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
Automatically generated mirror for `config-server/src/grpc_control/grpc_service.go`.

> **Essential Process**:
> Manages the gRPC server lifecycle on the Shadow Port (3307), registering ConfigControlServiceServer and health checks for remote management.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/grpc_control/config_server.pb.go.md|ControlResponse.String]] (method: calls)
- [[config-server/src/grpc_control/config_server.pb.go.md|config_server.pb.go]] (same_package)
- [[config-server/src/grpc_control/config_server_grpc.pb.go.md|RegisterConfigControlServiceServer]] (function: calls)
- [[config-server/src/grpc_control/config_server_grpc.pb.go.md|config_server_grpc.pb.go]] (same_package)
- [[config-server/src/grpc_control/grpc_service.go.md|GRPCService.IsRunning]] (method: defines_method) — *IsRunning returns whether the gRPC server is running*
- [[config-server/src/grpc_control/grpc_service.go.md|GRPCService.Start]] (method: defines_method) — *Start starts the gRPC server (Non-blocking)*
- [[config-server/src/grpc_control/grpc_service.go.md|GRPCService.Stop]] (method: defines_method) — *Stop gracefully stops the gRPC server*
- [[config-server/src/grpc_control/service.go.md|NewControlService]] (function: calls) — *NewControlService creates a new ControlServiceImpl instance*
- [[config-server/src/grpc_control/service.go.md|service.go]] (same_package)
- [[config-server/src/grpc_control/service_test.go.md|mockLogger.Error]] (method: calls)
- [[config-server/src/grpc_control/service_test.go.md|mockLogger.Info]] (method: calls)
- [[config-server/src/grpc_control/service_test.go.md|mockLogger.Warning]] (method: calls)
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (same_package)
- [[config-server/src/server/controller.go.md|controller.go]] (imports)
- [[config-server/src/server/server.go.md|NewServer]] (function: calls) — *NewServer creates a new Config Server.*
- [[config-server/src/store/persistence.go.md|PersistenceManager.Load]] (method: calls) — *If the file does not exist, it returns an empty ConfigMap and no error.*
- [[config-server/src/store/store.go.md|Store]] (struct: calls) — *100% lock-free reads while maintaining atomic, side-effect-free updates.*

### 🔌 Consumers (Inbound)
- [[config-server/cmd/config-server/main.go.md|main.go]] (calls)
- [[config-server/src/grpc_control/grpc_service.go.md|GRPCService.IsRunning]] (method: belongs_to) — *IsRunning returns whether the gRPC server is running*
- [[config-server/src/grpc_control/grpc_service.go.md|GRPCService.Start]] (method: belongs_to) — *Start starts the gRPC server (Non-blocking)*
- [[config-server/src/grpc_control/grpc_service.go.md|GRPCService.Stop]] (method: belongs_to) — *Stop gracefully stops the gRPC server*
- [[config-server/src/grpc_control/grpc_service.go.md|GRPCService]] (struct: belongs_to)
- [[config-server/src/grpc_control/grpc_service.go.md|GRPCService]] (struct: defines_method)
<<<<<<< HEAD
- [[config-server/src/grpc_control/grpc_service.go.md|NewGRPCService]] (function: belongs_to)
=======
- [[config-server/src/grpc_control/grpc_service.go.md|NewGRPCService]] (function: belongs_to) — *NewGRPCService creates a new GRPCService instance*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (calls)
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (same_package)
<!-- SYNC:END -->
