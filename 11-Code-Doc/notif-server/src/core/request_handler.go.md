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
Automatically generated mirror for `notif-server/src/core/request_handler.go`.

> **Essential Process**:
> Handles serialization and deserialization of notification messages using Cap'n Proto. Provides a high-performance binary encoding for cross-process communication. Failure Policy: Fail-Fast on malformed frames with explicit error return.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/request_handler.go.md|NotifNcapHandler.NotifNcapDeSerialize]] (method: defines_method) — *NotifNcapDeSerialize parses a packed Cap'n Proto byte slice, returning nil on error.*
- [[notif-server/src/core/request_handler.go.md|NotifNcapHandler.NotifNcapSerialize]] (method: defines_method) — *Allocates a fresh message arena per call and skips empty fields/lists to minimize allocations.*
- [[notif-server/src/core/test_logger_test.go.md|testNotifierLogger.SetLevel]] (method: calls)
- [[notif-server/src/core/test_logger_test.go.md|test_logger_test.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[notif-server/cmd/test/integration_test.go.md|integration_test.go]] (calls)
- [[notif-server/src/core/notifier.go.md|notifier.go]] (calls)
- [[notif-server/src/core/notifier.go.md|notifier.go]] (same_package)
- [[notif-server/src/core/notifier_test.go.md|notifier_test.go]] (calls)
- [[notif-server/src/core/notifier_test.go.md|notifier_test.go]] (same_package)
- [[notif-server/src/core/request_handler.go.md|DeserializeNotifMsg]] (function: belongs_to) — *unnecessary heap allocations on empty optional fields.*
- [[notif-server/src/core/request_handler.go.md|NewNotifHandler]] (function: belongs_to) — *NewNotifHandler creates a new NotifNcapHandler instance.*
- [[notif-server/src/core/request_handler.go.md|NotifNcapHandler.NotifNcapDeSerialize]] (method: belongs_to) — *NotifNcapDeSerialize parses a packed Cap'n Proto byte slice, returning nil on error.*
- [[notif-server/src/core/request_handler.go.md|NotifNcapHandler.NotifNcapSerialize]] (method: belongs_to) — *Allocates a fresh message arena per call and skips empty fields/lists to minimize allocations.*
- [[notif-server/src/core/request_handler.go.md|NotifNcapHandler]] (struct: belongs_to) — *NotifNcapHandler provides Cap'n Proto serialization helpers for notification frames.*
- [[notif-server/src/core/request_handler.go.md|NotifNcapHandler]] (struct: defines_method) — *NotifNcapHandler provides Cap'n Proto serialization helpers for notification frames.*
- [[notif-server/src/server/connection.go.md|connection.go]] (calls)
- [[notif-server/src/server/timeout_test.go.md|timeout_test.go]] (calls)
<!-- SYNC:END -->
