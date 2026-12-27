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
Automatically generated mirror for `distributed-config/src/network/proto_handler.go`.

> **Essential Process**:
> Protobuf protocol handler deserializing incoming wire messages from config-server, validating epoch and monotonic revisions against atomic RuntimeSnapshot state, and dispatching correlated responses and live update callbacks. Boundary Failure Policy: Rejects stale snapshots/deltas and revision gaps without mutating local state; surfaces ErrVersionConflict and protocol errors explicitly.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|Config.ApplyRemoteDelta]] (method: calls) — *or (0, false, ErrEpochMismatch) when a delta arrives from a new server epoch prior to full sync.*
- [[distributed-config/src/core/config.go.md|Config.GetLogger]] (method: calls) — *GetLogger returns the active non-owning Logger lock-free without ever returning nil.*
- [[distributed-config/src/core/config.go.md|Config.GetRuntimeSnapshot]] (method: calls) — *GetRuntimeSnapshot returns a consistent detached snapshot of live sections, server epoch, and revision.*
- [[distributed-config/src/core/config.go.md|Config.ReplaceRemoteSnapshot]] (method: calls) — *Across a server restart (different non-empty epoch), the new server snapshot is adopted unconditionally.*
- [[distributed-config/src/core/config.go.md|Config.ResetRuntimeRevision]] (method: calls) — *ResetRuntimeRevision clears tracked server epoch and revision without dropping current sections.*
- [[distributed-config/src/core/config.go.md|Config.SetVersion]] (method: calls) — *SetVersion atomically updates the tracked configuration revision while preserving live sections and epoch.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/network/client.go.md|Client.GetVersion]] (method: calls) — *GetVersion returns the last seen server configuration version.*
- [[distributed-config/src/network/client.go.md|client.go]] (same_package)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: defines_method) — *GetLastSeenVersion returns the last seen server revision lock-free via atomic load.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleIncoming]] (method: defines_method) — *HandleIncoming processes an incoming protobuf frame using the handler's registered callbacks.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoingWithRequestID]] (method: defines_method) — *HandleOutgoingWithRequestID builds an outgoing protobuf envelope carrying OCC version and request_id.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoingWithVersion]] (method: defines_method) — *HandleOutgoingWithVersion builds an outgoing message with an explicit version for OCC.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.ResetSessionVersion]] (method: defines_method) — *without server_epoch support can be resynchronized via GET_SYNC.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnGapDetected]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnLiveConfUpdate]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnRegistryUpdate]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnSyncApplied]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnUpdateResult]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.handleIncoming]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Critical]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Debug]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Info]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Logon]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Logout]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Report]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Schedule]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Stream]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Trade]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[distributed-config/distconf/rust/src/lib.rs.md|lib.rs]] (calls)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|bridge_test.go]] (calls)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (calls)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (imports)
- [[distributed-config/src/network/client.go.md|client.go]] (calls)
- [[distributed-config/src/network/client.go.md|client.go]] (same_package)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (calls)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (same_package)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: belongs_to) — *GetLastSeenVersion returns the last seen server revision lock-free via atomic load.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleIncoming]] (method: belongs_to) — *HandleIncoming processes an incoming protobuf frame using the handler's registered callbacks.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoingWithRequestID]] (method: belongs_to) — *HandleOutgoingWithRequestID builds an outgoing protobuf envelope carrying OCC version and request_id.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoingWithVersion]] (method: belongs_to) — *HandleOutgoingWithVersion builds an outgoing message with an explicit version for OCC.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.ResetSessionVersion]] (method: belongs_to) — *without server_epoch support can be resynchronized via GET_SYNC.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnGapDetected]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnLiveConfUpdate]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnRegistryUpdate]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnSyncApplied]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnUpdateResult]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.handleIncoming]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler]] (struct: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler]] (struct: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|NewConfigHandler]] (function: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Critical]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Debug]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Info]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Logon]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Logout]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Report]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Schedule]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Stream]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Trade]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Warning]] (method: belongs_to)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy]] (struct: belongs_to) — *without owning or closing the caller's logger.*
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy]] (struct: defines_method) — *without owning or closing the caller's logger.*
- [[distributed-config/src/network/sync_logic_test.go.md|sync_logic_test.go]] (calls)
- [[distributed-config/src/network/sync_logic_test.go.md|sync_logic_test.go]] (same_package)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (calls)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (imports)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (imports)
<!-- SYNC:END -->
