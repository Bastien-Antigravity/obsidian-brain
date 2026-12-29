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
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: calls)
- [[flexible-logger/src/models/level.go.md|Level]] (struct: calls) — *Level defines log levels*
- [[flexible-logger/src/models/level.go.md|level.go]] (imports)
- [[flexible-logger/src/models/level_test.go.md|level_test.go]] (imports)
- [[flexible-logger/src/serializers/capn_serializer.go.md|NewCapnpSerializer]] (function: calls)
- [[flexible-logger/src/serializers/capn_serializer.go.md|capn_serializer.go]] (same_package)
- [[flexible-logger/src/serializers/text_serializer.go.md|NewTextSerializer]] (function: calls)
- [[flexible-logger/src/serializers/text_serializer.go.md|TextSerializer.Serialize]] (method: calls)
- [[flexible-logger/src/serializers/text_serializer.go.md|text_serializer.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/serializers/serializer_test.go.md|BenchmarkCapnpSerializer]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|BenchmarkJSONSerializer]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|BenchmarkTextSerializer]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|TestCapnpSerializer]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|TestCapnpSerializer_LargePayloadOver64KBAndEmptyFields]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|TestJSONSerializer]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|TestTextSerializer]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|TestTextSerializer_EscapesNewlines]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|TestTextSerializer_WatchdogColumnAlignmentAndUTF8Truncation]] (function: belongs_to)
- [[flexible-logger/src/serializers/serializer_test.go.md|newBenchmarkEntry]] (function: belongs_to)
<!-- SYNC:END -->
