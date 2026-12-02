---
source: config-server/src/core/request_handler_test.go
workspace: config-server
type: code-mirror
status: auto-generated
last_sync: 2026-09-17 06:23:59.674589
microservice: config-server
tags:
- '#service/config-server'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: request_handler_test.go

## 📝 Description
Automatically generated mirror for `config-server/src/core/request_handler_test.go`.

> **Essential Process**:
> Unit tests for core.ProcessRequest, verifying command dispatching, protobuf unmarshaling, atomic PUT_SYNC updates, broadcast triggering, and error handling.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/core/request_handler.go.md|ProcessRequest]] (function: calls) — *It delegates to ProcessRequestWithVersion for atomic version-stamped execution.*
- [[config-server/src/core/request_handler.go.md|request_handler.go]] (same_package)
- [[config-server/src/store/persistence.go.md|persistence.go]] (imports)
- [[config-server/src/store/store.go.md|NewStore]] (function: calls) — *NewStore initializes a new Store with an empty config.*
- [[config-server/src/store/store.go.md|Store.Get]] (method: calls) — *Callers MUST treat the returned map as immutable.*
- [[config-server/src/store/store.go.md|Store.Replace]] (method: calls) — *Ensures the store "owns" the data by performing a deep copy.*

### 🔌 Consumers (Inbound)
- [[config-server/src/core/request_handler_test.go.md|TestProcessRequest_DeleteSync]] (function: belongs_to)
- [[config-server/src/core/request_handler_test.go.md|TestProcessRequest_GetSyncAndFullRefresh]] (function: belongs_to)
- [[config-server/src/core/request_handler_test.go.md|TestProcessRequest_MalformedProtobuf]] (function: belongs_to)
- [[config-server/src/core/request_handler_test.go.md|TestProcessRequest_PutSync_InvalidJSON]] (function: belongs_to)
- [[config-server/src/core/request_handler_test.go.md|TestProcessRequest_PutSync_OCC]] (function: belongs_to)
- [[config-server/src/core/request_handler_test.go.md|TestProcessRequest_PutSync_SentinelDeletion]] (function: belongs_to)
- [[config-server/src/core/request_handler_test.go.md|TestProcessRequest_PutSync_Success]] (function: belongs_to)
- [[config-server/src/core/request_handler_test.go.md|TestProcessRequest_UnknownCommand]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
