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
Automatically generated mirror for `distributed-config/src/network/network_test.go`.

> **Essential Process**:
> Unit test suite verifying ConfigProtoHandler message parsing, atomic LiveConfig store updates, and callback execution upon incoming network envelopes.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|Config.Delete]] (method: calls) — *If keys slice is empty, removes the entire section.*
- [[distributed-config/src/core/config.go.md|Config.Get]] (method: calls) — *Returns an empty string if not found.*
- [[distributed-config/src/core/config.go.md|Config.PreviewSet]] (method: calls) — *structurally sharing untouched immutable sections. Supports "__DELETED__" sentinel values.*
- [[distributed-config/src/core/config.go.md|Config.ReplaceLive]] (method: calls) — *ReplaceLive atomically replaces the entire live configuration snapshot under writeMu.*
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: calls) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/core/config_test.go.md|config_test.go]] (imports)
- [[distributed-config/src/network/client.go.md|Client.Close]] (method: calls) — *Close cancels pending requests, closes the active socket, and awaits reader/supervisor exit.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCC]] (method: calls) — *DeleteKeysWithOCC sends a deletion request with expected version for OCC validation.*
- [[distributed-config/src/network/client.go.md|Client.FullRefresh]] (method: calls) — *FullRefresh explicitly requests the full configuration from the server within DefaultRequestTimeout.*
- [[distributed-config/src/network/client.go.md|Client.GetConfig]] (method: calls) — *GetConfig fetches configuration from the server within DefaultRequestTimeout.*
- [[distributed-config/src/network/client.go.md|Client.GetVersion]] (method: calls) — *GetVersion returns the last seen server configuration version.*
- [[distributed-config/src/network/client.go.md|Client.State]] (method: calls) — *State returns the explicit connection/synchronization lifecycle state.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCCContext]] (method: calls) — *UpdateConfigMapWithOCCContext sends OCC updates bounded by ctx and returns the ACKed version and server epoch.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCC]] (method: calls) — *UpdateConfigMapWithOCC sends updates to the server with an expected version for Optimistic Concurrency Control.*
- [[distributed-config/src/network/client.go.md|Client.Watch]] (method: calls) — *and re-synchronizes authoritative state on reconnect without calling Receive() directly.*
- [[distributed-config/src/network/client.go.md|NewDisconnectedClient]] (function: calls) — *without requiring an immediate open TCP socket on cold startup.*
- [[distributed-config/src/network/client.go.md|client.go]] (same_package)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: calls) — *GetLastSeenVersion returns the last seen server revision lock-free via atomic load.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleIncoming]] (method: calls) — *HandleIncoming processes an incoming protobuf frame using the handler's registered callbacks.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoingWithVersion]] (method: calls) — *HandleOutgoingWithVersion builds an outgoing message with an explicit version for OCC.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnGapDetected]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnLiveConfUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnRegistryUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnUpdateResult]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|NewConfigHandler]] (function: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (same_package)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Load]] (method: calls)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/network/network_test.go.md|TestClient_SyncStateWatchRetryAndAmbiguousWriteTimeoutResync]] (function: belongs_to)
- [[distributed-config/src/network/network_test.go.md|TestDisconnectedClient_ReturnsError]] (function: belongs_to)
- [[distributed-config/src/network/network_test.go.md|TestNetworkProtoHandler]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (imports)
<!-- SYNC:END -->
