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
Automatically generated mirror for `notif-server/src/server/server.go`.

> **Essential Process**:
> Initializes and manages the dual-protocol notification server (TCP Cap'n Proto & gRPC Protobuf). Coordinates listener lifecycle, active client tracking, and deterministic teardown with the Notifier core. Failure Policy: Fail-Fast on listener bind failure; graceful connection close and WaitGroup synchronization on Stop().

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/controller.go.md|controller.go]] (imports)
- [[notif-server/src/grpc_control/notif_server_grpc.pb.go.md|RegisterNotifControlServiceServer]] (function: calls)
<<<<<<< HEAD
- [[notif-server/src/grpc_control/service.go.md|NewControlService]] (function: calls)
=======
- [[notif-server/src/grpc_control/service.go.md|NewControlService]] (function: calls) — *NewControlService creates a new ControlServiceImpl instance.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[notif-server/src/grpc_control/service.go.md|service.go]] (imports)
- [[notif-server/src/schemas/protobuf/notif_service.pb.go.md|notif_service.pb.go]] (imports)
- [[notif-server/src/schemas/protobuf/notif_service_grpc.pb.go.md|RegisterNotifServiceServer]] (function: calls)
- [[notif-server/src/server/connection.go.md|Server.handleConnection]] (method: calls)
- [[notif-server/src/server/connection.go.md|connection.go]] (same_package)
- [[notif-server/src/server/server.go.md|Server.Start]] (method: defines_method) — *Start listens for incoming TCP and gRPC connections.*
- [[notif-server/src/server/server.go.md|Server.Stop]] (method: defines_method) — *waiting for active client handlers to exit.*
- [[notif-server/src/server/server_test.go.md|mockLogger.Close]] (method: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.Debug]] (method: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.Error]] (method: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.Info]] (method: calls)
- [[notif-server/src/server/server_test.go.md|server_test.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[notif-server/cmd/notif-server/main.go.md|main.go]] (calls)
- [[notif-server/cmd/notif-server/main.go.md|main.go]] (imports)
- [[notif-server/cmd/notif-server/main_test.go.md|main_test.go]] (calls)
- [[notif-server/cmd/test/integration_test.go.md|integration_test.go]] (calls)
- [[notif-server/cmd/test/integration_test.go.md|integration_test.go]] (imports)
- [[notif-server/src/core/controller_test.go.md|controller_test.go]] (calls)
- [[notif-server/src/core/notifier_test.go.md|notifier_test.go]] (calls)
- [[notif-server/src/notifiers/notifiers_test.go.md|notifiers_test.go]] (calls)
- [[notif-server/src/server/server.go.md|NewServer]] (function: belongs_to) — *NewServer creates a new Notification Server.*
- [[notif-server/src/server/server.go.md|Server.Start]] (method: belongs_to) — *Start listens for incoming TCP and gRPC connections.*
- [[notif-server/src/server/server.go.md|Server.Stop]] (method: belongs_to) — *waiting for active client handlers to exit.*
- [[notif-server/src/server/server.go.md|Server]] (struct: belongs_to) — *Server orchestrates the TCP and gRPC listeners for notif-server.*
- [[notif-server/src/server/server.go.md|Server]] (struct: defines_method) — *Server orchestrates the TCP and gRPC listeners for notif-server.*
- [[notif-server/src/server/server_test.go.md|server_test.go]] (calls)
- [[notif-server/src/server/server_test.go.md|server_test.go]] (same_package)
- [[notif-server/src/server/timeout_test.go.md|timeout_test.go]] (calls)
- [[notif-server/src/server/timeout_test.go.md|timeout_test.go]] (same_package)
<!-- SYNC:END -->
