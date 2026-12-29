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
- [[flexible-logger/src/models/level.go.md|ParseLevelStrict]] (function: calls) — *ParseLevelStrict parses a canonical level token and returns an error for unknown values.*
- [[flexible-logger/src/models/level.go.md|ParseLevel]] (function: calls) — *on unrecognized or NOTSET tokens.*
- [[flexible-logger/src/models/level.go.md|level.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/log_engine_test.go.md|log_engine_test.go]] (imports)
- [[flexible-logger/src/models/level_test.go.md|TestLevel_String]] (function: belongs_to)
- [[flexible-logger/src/models/level_test.go.md|TestParseLevelStrict]] (function: belongs_to)
- [[flexible-logger/src/models/level_test.go.md|TestParseLevel]] (function: belongs_to)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (imports)
- [[flexible-logger/src/serializers/serializer_test.go.md|serializer_test.go]] (imports)
- [[flexible-logger/src/serializers/text_serializer.go.md|text_serializer.go]] (imports)
- [[flexible-logger/src/sink/sink_test.go.md|sink_test.go]] (imports)
- [[sandbox-testing/02-Scenarios/go/flexible_logger_dropin_test.go.md|flexible_logger_dropin_test.go]] (imports)
<!-- SYNC:END -->
