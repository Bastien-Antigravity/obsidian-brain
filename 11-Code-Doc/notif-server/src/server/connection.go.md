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
Automatically generated mirror for `notif-server/src/server/connection.go`.

> **Essential Process**:
> Handles individual SafeSocket TCP client connections, stable identity resolution, and persistent Cap'n Proto notification frame ingestion. Failure Policy: Drop malformed frames with ERROR log; prune idle connections after 10m; exit cleanly without spurious errors on EOF or server shutdown.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/controller.go.md|controller.go]] (imports)
<<<<<<< HEAD
- [[notif-server/src/core/notifier.go.md|Notifier.Notify]] (method: calls)
- [[notif-server/src/core/request_handler.go.md|DeserializeNotifMsg]] (function: calls)
=======
- [[notif-server/src/core/notifier.go.md|Notifier.Notify]] (method: calls) — *Notify sends a structured notification message.*
- [[notif-server/src/core/request_handler.go.md|DeserializeNotifMsg]] (function: calls) — *unnecessary heap allocations on empty optional fields.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[notif-server/src/server/connection.go.md|Server.handleConnection]] (method: defines_method)
- [[notif-server/src/server/server_test.go.md|mockLogger.Close]] (method: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.Error]] (method: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.Logon]] (method: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.Logout]] (method: calls)
- [[notif-server/src/server/server_test.go.md|mockLogger.Warning]] (method: calls)
- [[notif-server/src/server/server_test.go.md|server_test.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[notif-server/src/server/connection.go.md|Server.handleConnection]] (method: belongs_to)
- [[notif-server/src/server/connection.go.md|Server]] (struct: defines_method)
- [[notif-server/src/server/connection.go.md|isClosedConnError]] (function: belongs_to)
- [[notif-server/src/server/server.go.md|server.go]] (calls)
- [[notif-server/src/server/server.go.md|server.go]] (same_package)
<!-- SYNC:END -->
