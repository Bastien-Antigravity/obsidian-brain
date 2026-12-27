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
- [[distributed-config/src/core/config.go.md|Config.ReplaceLive]] (method: calls) — *ReplaceLive atomically replaces the entire live configuration snapshot under writeMu.*
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: calls) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: calls) — *GetLastSeenVersion returns the last seen server revision lock-free via atomic load.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleIncoming]] (method: calls) — *HandleIncoming processes an incoming protobuf frame using the handler's registered callbacks.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoingWithVersion]] (method: calls) — *HandleOutgoingWithVersion builds an outgoing message with an explicit version for OCC.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.ResetSessionVersion]] (method: calls) — *without server_epoch support can be resynchronized via GET_SYNC.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnLiveConfUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|NewConfigHandler]] (function: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/network/sync_logic_test.go.md|TestConfigProtoHandler_LargeUint64VersionRoundTrip]] (function: belongs_to)
- [[distributed-config/src/network/sync_logic_test.go.md|TestMergeBugReproduction]] (function: belongs_to)
- [[distributed-config/src/network/sync_logic_test.go.md|TestProtoHandler_ServerRestartResetAndAckDedup]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (imports)
<!-- SYNC:END -->
