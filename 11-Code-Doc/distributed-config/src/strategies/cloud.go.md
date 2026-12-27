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
Automatically generated mirror for `distributed-config/src/strategies/cloud.go`.

> **Essential Process**:
> Unified cloud configuration strategy implementation for Staging, Test, and Production, connecting over safe-socket to config-server for dynamic LiveConfig synchronization. Boundary Failure Policy: Cold-path Load fails fast on missing mandatory services or invalid IPs while permitting intentional offline cloud boot with background Watch() self-healing. Distributed writes reject offline mutations with ErrConfigServerOffline without silent local mutation.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/cgo_bridge/networking.go.md|GetCapability]] (function: calls) — *Uses ResolveCapability directly so only a single JSON serialization pass runs across FFI.*
- [[distributed-config/src/core/config.go.md|Config.ApplyCommittedDeletion]] (method: calls) — *has not already advanced runtime state to ackVersion or higher.*
- [[distributed-config/src/core/config.go.md|Config.ApplyCommittedMutation]] (method: calls) — *has not already advanced runtime state to ackVersion or higher (preventing stale overwrites).*
- [[distributed-config/src/core/config.go.md|Config.GetLogger]] (method: calls) — *GetLogger returns the active non-owning Logger lock-free without ever returning nil.*
- [[distributed-config/src/core/config.go.md|Config.GetRuntimeSnapshot]] (method: calls) — *GetRuntimeSnapshot returns a consistent detached snapshot of live sections, server epoch, and revision.*
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: calls) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*
- [[distributed-config/src/core/config.go.md|NewConfigWithCapabilities]] (function: calls) — *NewConfigWithCapabilities constructs a default Config pre-populated with an immutable capabilities snapshot.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/facade/config_facade.go.md|Config.DeleteKeysWithOutcome]] (method: calls) — *DeleteKeysWithOutcome removes specified section keys with OCC and returns an explicit WriteOutcome.*
- [[distributed-config/src/facade/config_facade.go.md|Config.SetWithOutcome]] (method: calls) — *SetWithOutcome updates configuration with OCC and returns an explicit WriteOutcome.*
- [[distributed-config/src/network/client.go.md|Client.Close]] (method: calls) — *Close cancels pending requests, closes the active socket, and awaits reader/supervisor exit.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCCMeta]] (method: calls) — *DeleteKeysWithOCCMeta sends OCC deletions within DefaultRequestTimeout and returns committed version and epoch.*
- [[distributed-config/src/network/client.go.md|Client.GetConfig]] (method: calls) — *GetConfig fetches configuration from the server within DefaultRequestTimeout.*
- [[distributed-config/src/network/client.go.md|Client.IsConnected]] (method: calls) — *IsConnected returns true if the client currently has an active socket connection.*
- [[distributed-config/src/network/client.go.md|Client.IsReadyForMutation]] (method: calls) — *IsReadyForMutation returns true when connected and (if sync is required) synchronized with server state.*
- [[distributed-config/src/network/client.go.md|Client.RequireSync]] (method: calls) — *RequireSync enforces that remote mutations require an active synchronized snapshot.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCCMeta]] (method: calls) — *UpdateConfigMapWithOCCMeta sends OCC updates within DefaultRequestTimeout and returns committed version and epoch.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfig]] (method: calls) — *UpdateConfig sends the entire current live configuration to the server.*
- [[distributed-config/src/network/client.go.md|Client.Watch]] (method: calls) — *and re-synchronizes authoritative state on reconnect without calling Receive() directly.*
- [[distributed-config/src/network/client.go.md|NewClient]] (function: calls) — *NewClient creates a new Config Client, connects to config-server, and starts its single reader loop.*
- [[distributed-config/src/network/client.go.md|NewDisconnectedClient]] (function: calls) — *without requiring an immediate open TCP socket on cold startup.*
- [[distributed-config/src/network/client.go.md|client.go]] (imports)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnSyncApplied]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Info]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Warning]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (imports)
- [[distributed-config/src/network/request_router.go.md|request_router.go]] (imports)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Close]] (method: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeysWithOCC]] (method: defines_method) — *DeleteKeysWithOCC sends key deletion request to the server with OCC validation.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeysWithOutcome]] (method: defines_method) — *Rejects offline deletions with ErrConfigServerOffline without mutating local runtime state.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeys]] (method: defines_method) — *DeleteKeys sends key deletion request to the server and waits for ACK before deleting locally.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.GetHandler]] (method: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Load]] (method: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Name]] (method: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOCC]] (method: defines_method) — *SetWithOCC pushes updates with an expected version to validate OCC.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOutcome]] (method: defines_method) — *Note: WriteCommitted confirms server in-memory acceptance (ACK); disk persistence is asynchronous.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Set]] (method: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Sync]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/factory/config_factory.go.md|config_factory.go]] (imports)
- [[distributed-config/src/network/client.go.md|client.go]] (calls)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (calls)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Close]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeysWithOCC]] (method: belongs_to) — *DeleteKeysWithOCC sends key deletion request to the server with OCC validation.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeysWithOutcome]] (method: belongs_to) — *Rejects offline deletions with ErrConfigServerOffline without mutating local runtime state.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeys]] (method: belongs_to) — *DeleteKeys sends key deletion request to the server and waits for ACK before deleting locally.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.GetHandler]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Load]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Name]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOCC]] (method: belongs_to) — *SetWithOCC pushes updates with an expected version to validate OCC.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOutcome]] (method: belongs_to) — *Note: WriteCommitted confirms server in-memory acceptance (ACK); disk persistence is asynchronous.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Set]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Sync]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy]] (struct: belongs_to) — *CloudStrategy: Unified strategy for Staging, Test, and Production.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy]] (struct: defines_method) — *CloudStrategy: Unified strategy for Staging, Test, and Production.*
- [[distributed-config/src/strategies/cloud.go.md|NewTestStrategy]] (function: belongs_to) — *NewTestStrategy returns the canonical CloudStrategy configured for the "test" profile.*
- [[distributed-config/src/strategies/cloud.go.md|hydrateCapabilitiesFromLiveConfig]] (function: belongs_to) — *maps/slices against flat string overwrites while purging keys deleted on FULL_REFRESH.*
- [[distributed-config/src/strategies/cloud.go.md|isWildcardBindKey]] (function: belongs_to) — *isWildcardBindKey reports whether key is an endpoint host field holding a wildcard bind IP.*
- [[distributed-config/src/strategies/cloud.go.md|syncCapabilitiesToLiveConfig]] (function: belongs_to) — *capabilities snapshot into a map[string]map[string]string delta and merges them into LiveConfig.*
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (same_package)
<!-- SYNC:END -->
