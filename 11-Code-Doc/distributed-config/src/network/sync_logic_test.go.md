---
microservice: distributed-config
type: note
status: active
tags:
- '#service/distributed-config'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `distributed-config/src/network/sync_logic_test.go`.

> **Essential Process**:
> Regression and sync logic test suite verifying that broadcast synchronization deep-merges delta updates into LiveConfig without dropping untouched sections.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|Config.Get]] (method: calls) — *Returns an empty string if not found.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: calls)
<<<<<<< HEAD
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleIncoming]] (method: calls) — *HandleIncoming processes incoming configurations and registries*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.ResetSessionVersion]] (method: calls)
=======
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleIncoming]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.ResetSessionVersion]] (method: calls) — *restarted config-server with a lower store revision can be resynchronized via GET_SYNC.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnLiveConfUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|NewConfigHandler]] (function: calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (same_package)
- [[distributed-config/src/schemas/config.pb.go.md|config.pb.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/network/sync_logic_test.go.md|TestMergeBugReproduction]] (function: belongs_to)
- [[distributed-config/src/network/sync_logic_test.go.md|TestProtoHandler_ServerRestartResetAndAckDedup]] (function: belongs_to)
<!-- SYNC:END -->
