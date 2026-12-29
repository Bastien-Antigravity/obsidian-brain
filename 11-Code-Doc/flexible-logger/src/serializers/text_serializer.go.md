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
Automatically generated mirror for `flexible-logger/src/serializers/text_serializer.go`.

> **Essential Process**:
> Single-allocation fixed-width 8-column text serialization engine mirroring Rust log-server output format and watchdog-agent shipper column offsets.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: calls)
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/models/level_test.go.md|level_test.go]] (imports)
- [[flexible-logger/src/serializers/text_serializer.go.md|TextSerializer.Serialize]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (calls)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (imports)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (imports)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (calls)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (imports)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (imports)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (imports)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (imports)
- [[flexible-logger/src/serializers/serializer_test.go.md|serializer_test.go]] (calls)
- [[flexible-logger/src/serializers/serializer_test.go.md|serializer_test.go]] (same_package)
- [[flexible-logger/src/serializers/text_serializer.go.md|NewTextSerializer]] (function: belongs_to)
- [[flexible-logger/src/serializers/text_serializer.go.md|TextSerializer.Serialize]] (method: belongs_to)
- [[flexible-logger/src/serializers/text_serializer.go.md|TextSerializer]] (struct: belongs_to) — *TextSerializer serializes logs to a human-readable fixed-width 8-column text format.*
- [[flexible-logger/src/serializers/text_serializer.go.md|TextSerializer]] (struct: defines_method) — *TextSerializer serializes logs to a human-readable fixed-width 8-column text format.*
- [[flexible-logger/src/serializers/text_serializer.go.md|appendMetaField]] (function: belongs_to)
- [[flexible-logger/src/serializers/text_serializer.go.md|appendPaddedColumn]] (function: belongs_to)
- [[flexible-logger/src/serializers/text_serializer.go.md|appendSanitizedMessage]] (function: belongs_to)
- [[flexible-logger/src/serializers/text_serializer.go.md|appendSanitizedStack]] (function: belongs_to)
- [[flexible-logger/src/serializers/text_serializer.go.md|rfc3339NanoFixed]] (constant: belongs_to)
- [[flexible-logger/src/serializers/text_serializer.go.md|spaces33]] (constant: belongs_to)
- [[flexible-logger/src/sink/console.go.md|console.go]] (calls)
- [[flexible-logger/src/sink/console.go.md|console.go]] (imports)
<!-- SYNC:END -->
