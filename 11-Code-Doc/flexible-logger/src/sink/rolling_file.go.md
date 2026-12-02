---
source: flexible-logger/src/sink/rolling_file.go
workspace: flexible-logger
type: code-mirror
status: auto-generated
last_sync: 2026-10-11 13:58:54.678851
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: rolling_file.go

## 📝 Description
Automatically generated mirror for `flexible-logger/src/sink/rolling_file.go`.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.Close]] (method: defines_method) — *Flush syncs buffered OS writes for the active log file to disk without closing it.*
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.Write]] (method: defines_method) — *Write writes data to the current file, rotating beforehand if size exceeds maxBytes.*
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.reopenAppend]] (method: defines_method)
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.rotate]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (imports)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (calls)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (imports)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (calls)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (calls)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (imports)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (imports)
- [[flexible-logger/src/profiles/minimal.go.md|minimal.go]] (imports)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (imports)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (imports)
- [[flexible-logger/src/sink/rolling_file.go.md|NewRollingFileWriter]] (function: belongs_to) — *NewRollingFileWriter initializes a new RollingFileWriter.*
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.Close]] (method: belongs_to) — *Flush syncs buffered OS writes for the active log file to disk without closing it.*
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.Write]] (method: belongs_to) — *Write writes data to the current file, rotating beforehand if size exceeds maxBytes.*
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.reopenAppend]] (method: belongs_to)
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter.rotate]] (method: belongs_to)
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter]] (struct: belongs_to) — *RollingFileWriter implements io.WriteCloser with size-based rotation.*
- [[flexible-logger/src/sink/rolling_file.go.md|RollingFileWriter]] (struct: defines_method) — *RollingFileWriter implements io.WriteCloser with size-based rotation.*
- [[flexible-logger/src/sink/rolling_file_test.go.md|rolling_file_test.go]] (calls)
- [[flexible-logger/src/sink/rolling_file_test.go.md|rolling_file_test.go]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
