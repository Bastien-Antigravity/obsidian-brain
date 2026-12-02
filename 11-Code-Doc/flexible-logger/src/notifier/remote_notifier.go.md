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
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetLevel]] (method: calls) — *SetLevel sets the current log level.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *It formats the error as a LogEntry to maintain consistency.*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/models/notif_message.go.md|notif_message.go]] (imports)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Close]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.DroppedCount]] (method: defines_method) — *DroppedCount returns the total number of remote notifications dropped due to buffer saturation.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Notify]] (method: defines_method)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.serialize]] (method: defines_method) — *It uses the locally replicated NotifierMsg schema.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.worker]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/notifier/notifier_test.go.md|notifier_test.go]] (calls)
- [[flexible-logger/src/notifier/notifier_test.go.md|notifier_test.go]] (same_package)
- [[flexible-logger/src/notifier/remote_notifier.go.md|NewRemoteNotifier]] (function: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Close]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.DroppedCount]] (method: belongs_to) — *DroppedCount returns the total number of remote notifications dropped due to buffer saturation.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.Notify]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.serialize]] (method: belongs_to) — *It uses the locally replicated NotifierMsg schema.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier.worker]] (method: belongs_to)
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier]] (struct: belongs_to) — *RemoteNotifier sends notifications to a remote govenv NotifServer.*
- [[flexible-logger/src/notifier/remote_notifier.go.md|RemoteNotifier]] (struct: defines_method) — *RemoteNotifier sends notifications to a remote govenv NotifServer.*
- [[flexible-logger/src/profiles/common.go.md|common.go]] (calls)
<!-- SYNC:END -->
