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
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: calls) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/core/defaults.go.md|NewDefaultConfig]] (function: calls)
<<<<<<< HEAD
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCC]] (method: calls) — *DeleteKeys sends a deletion request for specific section keys to the server and waits for ACK.*
- [[distributed-config/src/network/client.go.md|Client.FullRefresh]] (method: calls)
- [[distributed-config/src/network/client.go.md|Client.GetConfig]] (method: calls)
- [[distributed-config/src/network/client.go.md|Client.GetVersion]] (method: calls)
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCC]] (method: calls)
=======
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCC]] (method: calls) — *Returns ErrVersionConflict if the server version does not match expectedVersion.*
- [[distributed-config/src/network/client.go.md|Client.FullRefresh]] (method: calls) — *FullRefresh explicitly requests the full configuration from the server.*
- [[distributed-config/src/network/client.go.md|Client.GetConfig]] (method: calls) — *GetConfig fetches configuration from the server.*
- [[distributed-config/src/network/client.go.md|Client.GetVersion]] (method: calls) — *GetVersion returns the last seen server configuration version.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCC]] (method: calls) — *Returns ErrVersionConflict if the server version does not match expectedVersion.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[distributed-config/src/network/client.go.md|client.go]] (same_package)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleIncoming]] (method: calls) — *HandleIncoming processes incoming configurations and registries*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoingWithVersion]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoing]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnGapDetected]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnLiveConfUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnRegistryUpdate]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnUpdateResult]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|NewConfigHandler]] (function: calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (same_package)
- [[distributed-config/src/schemas/config.pb.go.md|config.pb.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/network/network_test.go.md|TestDisconnectedClient_ReturnsError]] (function: belongs_to)
- [[distributed-config/src/network/network_test.go.md|TestNetworkProtoHandler]] (function: belongs_to)
<!-- SYNC:END -->
