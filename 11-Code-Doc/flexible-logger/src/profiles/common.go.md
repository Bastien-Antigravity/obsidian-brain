---
source: flexible-logger/src/profiles/common.go
workspace: flexible-logger
type: code-mirror
status: auto-generated
<<<<<<< HEAD
last_sync: 2026-12-02T18:15:08.929750
=======
last_sync: 2026-11-29T15:48:55.754961
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
---

# Mirror: common.go

## 📝 Description
Automatically generated mirror for `flexible-logger/src/profiles/common.go`.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/interfaces/sink.go.md|sink.go]] (imports)
- [[flexible-logger/src/notifier/local_notifier.go.md|NewLocalNotifier]] (function: calls)
- [[flexible-logger/src/notifier/local_notifier.go.md|local_notifier.go]] (imports)
- [[flexible-logger/src/notifier/remote_notifier.go.md|NewRemoteNotifier]] (function: calls)
<<<<<<< HEAD
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropNotifier]] (method: calls)
=======
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropNotifier]] (method: calls) — *SetDropNotifier attaches a Notifier (e.g., RemoteNotifier / Telegram) to receive throttled buffer saturation alerts.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (calls)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (same_package)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (calls)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (same_package)
- [[flexible-logger/src/profiles/common.go.md|attachNotifier]] (function: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|publicIPPtr]] (function: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|resolveServerCap]] (function: belongs_to)
- [[flexible-logger/src/profiles/common.go.md|serverCap]] (struct: belongs_to)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (calls)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (same_package)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (calls)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (same_package)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (same_package)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
