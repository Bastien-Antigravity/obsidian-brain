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
- [[flexible-logger/src/models/notif_message.go.md|notif_message.go]] (imports)
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.Close]] (method: defines_method)
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.DroppedCount]] (method: defines_method) — *DroppedCount returns the total number of notifications dropped due to local queue saturation.*
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.Notify]] (method: defines_method)
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.SetQueue]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.Close]] (method: belongs_to)
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.DroppedCount]] (method: belongs_to) — *DroppedCount returns the total number of notifications dropped due to local queue saturation.*
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.Notify]] (method: belongs_to)
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier.SetQueue]] (method: belongs_to)
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier]] (struct: belongs_to) — *LocalNotifier sends notifications to a local channel instead of a network socket.*
- [[flexible-logger/src/notifier/local_notifier.go.md|LocalNotifier]] (struct: defines_method) — *LocalNotifier sends notifications to a local channel instead of a network socket.*
- [[flexible-logger/src/notifier/local_notifier.go.md|NewLocalNotifier]] (function: belongs_to)
- [[flexible-logger/src/notifier/notifier_test.go.md|notifier_test.go]] (calls)
- [[flexible-logger/src/notifier/notifier_test.go.md|notifier_test.go]] (same_package)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/minimal.go.md|minimal.go]] (calls)
- [[flexible-logger/src/profiles/minimal.go.md|minimal.go]] (imports)
- [[flexible-logger/src/profiles/notif_logger.go.md|notif_logger.go]] (calls)
- [[flexible-logger/src/profiles/notif_logger.go.md|notif_logger.go]] (imports)
<!-- SYNC:END -->
