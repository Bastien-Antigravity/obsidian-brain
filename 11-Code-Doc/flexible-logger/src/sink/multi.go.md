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
Automatically generated mirror for `flexible-logger/src/sink/multi.go`.

> **Essential Process**:
> Fan-out sink broadcasting a single LogEntry across multiple downstream destination sinks using atomic reference counting and structured error joining.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Close]] (method: defines_method)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Flush]] (method: defines_method) — *Flush flushes all child sinks that implement interfaces.Flusher.*
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Write]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (calls)
- [[flexible-logger/src/engine/entry_dispatch.go.md|entry_dispatch.go]] (imports)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (calls)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/sink/async.go.md|async.go]] (calls)
- [[flexible-logger/src/sink/async.go.md|async.go]] (same_package)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Close]] (method: belongs_to)
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Flush]] (method: belongs_to) — *Flush flushes all child sinks that implement interfaces.Flusher.*
- [[flexible-logger/src/sink/multi.go.md|MultiSink.Write]] (method: belongs_to)
- [[flexible-logger/src/sink/multi.go.md|MultiSink]] (struct: belongs_to) — *It implements the Fan-Out pattern.*
- [[flexible-logger/src/sink/multi.go.md|MultiSink]] (struct: defines_method) — *It implements the Fan-Out pattern.*
- [[flexible-logger/src/sink/multi.go.md|NewMultiSink]] (function: belongs_to)
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (calls)
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (same_package)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (calls)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (same_package)
<!-- SYNC:END -->
