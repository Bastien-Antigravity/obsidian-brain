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
- [[flexible-logger/src/models/entry.go.md|LogEntry.Release]] (method: defines_method)
- [[flexible-logger/src/models/entry.go.md|LogEntry.Reset]] (method: defines_method)
- [[flexible-logger/src/models/entry.go.md|LogEntry.Retain]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (calls)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (calls)
- [[flexible-logger/src/models/entry.go.md|LogEntry.Release]] (method: belongs_to)
- [[flexible-logger/src/models/entry.go.md|LogEntry.Reset]] (method: belongs_to)
- [[flexible-logger/src/models/entry.go.md|LogEntry.Retain]] (method: belongs_to)
- [[flexible-logger/src/models/entry.go.md|LogEntry]] (struct: belongs_to) — *It is designed to be pooled to reduce allocations.*
- [[flexible-logger/src/models/entry.go.md|LogEntry]] (struct: defines_method) — *It is designed to be pooled to reduce allocations.*
- [[flexible-logger/src/models/entry_test.go.md|entry_test.go]] (calls)
- [[flexible-logger/src/models/entry_test.go.md|entry_test.go]] (same_package)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (calls)
- [[flexible-logger/src/sink/async.go.md|async.go]] (calls)
- [[flexible-logger/src/sink/multi.go.md|multi.go]] (calls)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (calls)
- [[flexible-logger/src/sink/writer.go.md|writer.go]] (calls)
<!-- SYNC:END -->
