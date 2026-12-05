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
Automatically generated mirror for `notif-server/src/server/timeout_test.go`.

> **Essential Process**:
> Verifies the IdleTimeout refresh and framing behavior of the notification server. Ensures that the server maintains persistent connections and receives sequential packed Cap'n Proto frames without relying on external config symlinks.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/notif/cpp/NotificationClient.hpp.md|NotificationClient.Send]] (method: calls)
- [[notif-server/src/core/controller.go.md|controller.go]] (imports)
<<<<<<< HEAD
- [[notif-server/src/core/request_handler.go.md|NewNotifHandler]] (function: calls)
- [[notif-server/src/core/request_handler.go.md|NotifNcapHandler.NotifNcapSerialize]] (method: calls)
=======
- [[notif-server/src/core/request_handler.go.md|NewNotifHandler]] (function: calls) — *NewNotifHandler creates a new NotifNcapHandler instance.*
- [[notif-server/src/core/request_handler.go.md|NotifNcapHandler.NotifNcapSerialize]] (method: calls) — *Allocates a fresh message arena per call and skips empty fields/lists to minimize allocations.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[notif-server/src/interfaces/notifier.go.md|notifier.go]] (imports)
- [[notif-server/src/server/server.go.md|NewServer]] (function: calls) — *NewServer creates a new Notification Server.*
- [[notif-server/src/server/server.go.md|Server.Start]] (method: calls) — *Start listens for incoming TCP and gRPC connections.*
- [[notif-server/src/server/server.go.md|Server.Stop]] (method: calls) — *waiting for active client handlers to exit.*
- [[notif-server/src/server/server.go.md|server.go]] (same_package)
- [[notif-server/src/server/server_test.go.md|allocateFreePort]] (function: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.Close]] (method: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.getLogs]] (method: calls)
- [[notif-server/src/server/server_test.go.md|newServerTestConfig]] (function: calls)
- [[notif-server/src/server/server_test.go.md|server_test.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[notif-server/src/server/timeout_test.go.md|TestIdleTimeoutFix]] (function: belongs_to)
<!-- SYNC:END -->
