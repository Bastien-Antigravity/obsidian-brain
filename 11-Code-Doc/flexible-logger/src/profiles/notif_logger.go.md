---
microservice: flexible-logger
type: note
status: active
tags:
- '#service/flexible-logger'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/interfaces/sink.go.md|sink.go]] (imports)
- [[flexible-logger/src/models/notif_message.go.md|notif_message.go]] (imports)
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.SetQueue]] (method: calls)
- [[flexible-logger/src/notifier/local_notifier.go.md|local_notifier.go]] (imports)
- [[flexible-logger/src/profiles/no_lock.go.md|NewNoLockLogger]] (function: calls) — *- Notif (Async)*
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (same_package)
- [[flexible-logger/src/profiles/notif_logger.go.md|NotifLoggerWrapper.SetLocalNotifQueue]] (method: defines_method)
<<<<<<< HEAD
- [[flexible-logger/src/profiles/notif_logger.go.md|NotifLoggerWrapper.Unwrap]] (method: defines_method) — *Flush drains buffered entries on the underlying logger without closing it.*
=======
- [[flexible-logger/src/profiles/notif_logger.go.md|NotifLoggerWrapper.Unwrap]] (method: defines_method) — *Unwrap returns the underlying Logger instance.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/profiles/notif_logger.go.md|NewNotifLogger]] (function: belongs_to) — *NewNotifLogger creates an asynchronous logger wired with LocalNotifier.*
- [[flexible-logger/src/profiles/notif_logger.go.md|NotifLoggerWrapper.SetLocalNotifQueue]] (method: belongs_to)
- [[flexible-logger/src/profiles/notif_logger.go.md|NotifLoggerWrapper.Unwrap]] (method: belongs_to) — *Flush drains buffered entries on the underlying logger without closing it.*
- [[flexible-logger/src/profiles/notif_logger.go.md|NotifLoggerWrapper]] (struct: belongs_to) — *NotifLoggerWrapper wraps LogEngine to expose SetLocalNotifQueue*
- [[flexible-logger/src/profiles/notif_logger.go.md|NotifLoggerWrapper]] (struct: defines_method) — *NotifLoggerWrapper wraps LogEngine to expose SetLocalNotifQueue*
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (calls)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (same_package)
<!-- SYNC:END -->
