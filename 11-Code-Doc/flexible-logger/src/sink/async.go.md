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

## 📝 Description
Automatically generated mirror for `flexible-logger/src/sink/async.go`.

> **Essential Process**:
> Lock-free asynchronous channel-buffered sink decoupling caller execution from underlying I/O latency. Failure policy: Drop-Newest + Throttled WARNING on buffer saturation; atomic in-flight writer drain + bounded drain timeout with fast abort on Close().

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalError]] (function: calls) — *for genuine internal operation failures (e.g., file I/O, rotation, flush, or close errors).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|ReportInternalWarning]] (function: calls) — *or non-audit sink fallback).*
- [[flexible-logger/src/error_handler/fallback_logger.go.md|fallback_logger.go]] (imports)
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: calls)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.Close]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.DroppedCount]] (method: defines_method) — *DroppedCount returns the total number of log entries dropped due to buffer saturation or shutdown abort.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.Flush]] (method: defines_method) — *downstream without closing the sink.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDrainTimeout]] (method: defines_method) — *SetDrainTimeout overrides the maximum duration Close() will wait for the buffer to drain.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropAlertInterval]] (method: defines_method) — *SetDropAlertInterval overrides the minimum duration between throttled buffer-drop alerts (default 60s).*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropNotifier]] (method: defines_method) — *SetDropNotifier attaches a Notifier (e.g., RemoteNotifier / Telegram) to receive throttled buffer saturation alerts.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetOnDropAlert]] (method: defines_method) — *SetOnDropAlert registers an optional callback invoked at most once per dropAlertInterval when logs are dropped.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetOnError]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.Write]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.closeDownstream]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.closeEnqueueAndWait]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.discardAbortedItem]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.enterEnqueue]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.getDrainTimeout]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.handleFlushItem]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.leaveEnqueue]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.maybeTriggerDropAlert]] (method: defines_method)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.worker]] (method: defines_method)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Close]] (method: calls)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Flush]] (method: calls) — *Flush flushes all child sinks that implement interfaces.Flusher.*
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Write]] (method: calls)
- [[flexible-logger/src/sink/multi.go.md|multi.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (calls)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/notifier/remote_notifier.go.md|remote_notifier.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (calls)
- [[flexible-logger/src/profiles/minimal.go.md|minimal.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.Close]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.DroppedCount]] (method: belongs_to) — *DroppedCount returns the total number of log entries dropped due to buffer saturation or shutdown abort.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.Flush]] (method: belongs_to) — *downstream without closing the sink.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDrainTimeout]] (method: belongs_to) — *SetDrainTimeout overrides the maximum duration Close() will wait for the buffer to drain.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropAlertInterval]] (method: belongs_to) — *SetDropAlertInterval overrides the minimum duration between throttled buffer-drop alerts (default 60s).*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetDropNotifier]] (method: belongs_to) — *SetDropNotifier attaches a Notifier (e.g., RemoteNotifier / Telegram) to receive throttled buffer saturation alerts.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetOnDropAlert]] (method: belongs_to) — *SetOnDropAlert registers an optional callback invoked at most once per dropAlertInterval when logs are dropped.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink.SetOnError]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.Write]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.closeDownstream]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.closeEnqueueAndWait]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.discardAbortedItem]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.enterEnqueue]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.getDrainTimeout]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.handleFlushItem]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.leaveEnqueue]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.maybeTriggerDropAlert]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink.worker]] (method: belongs_to)
- [[flexible-logger/src/sink/async.go.md|AsyncSink]] (struct: belongs_to) — *with a lock-free atomic enqueue/shutdown gate.*
- [[flexible-logger/src/sink/async.go.md|AsyncSink]] (struct: defines_method) — *with a lock-free atomic enqueue/shutdown gate.*
- [[flexible-logger/src/sink/async.go.md|NewAsyncSink]] (function: belongs_to)
- [[flexible-logger/src/sink/async.go.md|asyncClosingBit]] (constant: belongs_to)
- [[flexible-logger/src/sink/async.go.md|asyncItem]] (struct: belongs_to)
- [[flexible-logger/src/sink/async.go.md|defaultAsyncBufferSize]] (constant: belongs_to)
- [[flexible-logger/src/sink/async.go.md|defaultAsyncDrainWait]] (constant: belongs_to)
- [[flexible-logger/src/sink/async.go.md|defaultDropAlertWindow]] (constant: belongs_to)
- [[flexible-logger/src/sink/async.go.md|defaultWorkerStopGrace]] (constant: belongs_to)
- [[flexible-logger/src/sink/async.go.md|dropNotifierConfig]] (struct: belongs_to)
- [[flexible-logger/src/sink/async.go.md|minWorkerStopGrace]] (constant: belongs_to)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (calls)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (same_package)
<!-- SYNC:END -->
