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
Automatically generated mirror for `flexible-logger/src/serializers/capn_serializer.go`.

> **Essential Process**:
> Binary serialization engine mapping LogEntry structures to canonical SSoT Cap'n Proto LoggerMsg wire format with pooled arena recycling and empty-field pointer elision.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetLevel]] (method: calls) — *SetLevel sets the current log level.*
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/serializers/capn_serializer.go.md|CapnpSerializer.Serialize]] (method: defines_method) — *Serialize converts LogEntry to packed bytes using the canonical LoggerMsg Cap'n Proto schema.*

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (calls)
- [[flexible-logger/src/profiles/builder.go.md|builder.go]] (imports)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (calls)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (calls)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (calls)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (calls)
- [[flexible-logger/src/serializers/capn_serializer.go.md|CapnpSerializer.Serialize]] (method: belongs_to) — *Serialize converts LogEntry to packed bytes using the canonical LoggerMsg Cap'n Proto schema.*
- [[flexible-logger/src/serializers/capn_serializer.go.md|CapnpSerializer]] (struct: belongs_to) — *CapnpSerializer implements the Serializer interface using the canonical SSoT LoggerMsg schema.*
- [[flexible-logger/src/serializers/capn_serializer.go.md|CapnpSerializer]] (struct: defines_method) — *CapnpSerializer implements the Serializer interface using the canonical SSoT LoggerMsg schema.*
- [[flexible-logger/src/serializers/capn_serializer.go.md|NewCapnpSerializer]] (function: belongs_to)
- [[flexible-logger/src/serializers/capn_serializer.go.md|mapLevel]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|serializer_test.go]] (calls)
- [[flexible-logger/src/serializers/serializer_test.go.md|serializer_test.go]] (same_package)
<!-- SYNC:END -->
