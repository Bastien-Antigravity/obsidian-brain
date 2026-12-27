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
Automatically generated mirror for `distributed-config/src/network/client.go`.

> **Essential Process**:
> safe-socket network client managing a single reader loop per active TCP connection, request_id-correlated pending RPC multiplexing, bounded context timeouts, and exponential-backoff background reconnection supervision with config-server. Boundary Failure Policy: Bounded request timeouts (default 5s), immediate caller wakeup on disconnect/close, and Retry-Backoff reconnection in Watch().

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|Config.GetLogger]] (method: calls) — *GetLogger returns the active non-owning Logger lock-free without ever returning nil.*
- [[distributed-config/src/core/config.go.md|Config.GetRuntimeSnapshot]] (method: calls) — *GetRuntimeSnapshot returns a consistent detached snapshot of live sections, server epoch, and revision.*
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/core/config_test.go.md|config_test.go]] (imports)
- [[distributed-config/src/network/client.go.md|Client.Close]] (method: defines_method) — *Close cancels pending requests, closes the active socket, and awaits reader/supervisor exit.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCCContext]] (method: defines_method) — *DeleteKeysWithOCCContext sends OCC deletions bounded by ctx and returns the ACKed version and server epoch.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCCMeta]] (method: defines_method) — *DeleteKeysWithOCCMeta sends OCC deletions within DefaultRequestTimeout and returns committed version and epoch.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCC]] (method: defines_method) — *DeleteKeysWithOCC sends a deletion request with expected version for OCC validation.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeys]] (method: defines_method) — *DeleteKeys sends a deletion request for specific section keys to the server and waits for ACK.*
- [[distributed-config/src/network/client.go.md|Client.FullRefreshContext]] (method: defines_method) — *FullRefreshContext explicitly requests the full configuration snapshot bounded by ctx.*
- [[distributed-config/src/network/client.go.md|Client.FullRefresh]] (method: defines_method) — *FullRefresh explicitly requests the full configuration from the server within DefaultRequestTimeout.*
- [[distributed-config/src/network/client.go.md|Client.GetConfigContext]] (method: defines_method) — *GetConfigContext fetches a full configuration snapshot bounded by ctx.*
- [[distributed-config/src/network/client.go.md|Client.GetConfig]] (method: defines_method) — *GetConfig fetches configuration from the server within DefaultRequestTimeout.*
- [[distributed-config/src/network/client.go.md|Client.GetVersion]] (method: defines_method) — *GetVersion returns the last seen server configuration version.*
- [[distributed-config/src/network/client.go.md|Client.IsConnected]] (method: defines_method) — *IsConnected returns true if the client currently has an active socket connection.*
- [[distributed-config/src/network/client.go.md|Client.IsReadyForMutation]] (method: defines_method) — *IsReadyForMutation returns true when connected and (if sync is required) synchronized with server state.*
- [[distributed-config/src/network/client.go.md|Client.IsSynchronized]] (method: defines_method) — *IsSynchronized returns true when the active connection has completed authoritative snapshot sync.*
- [[distributed-config/src/network/client.go.md|Client.RequireSync]] (method: defines_method) — *RequireSync enforces that remote mutations require an active synchronized snapshot.*
- [[distributed-config/src/network/client.go.md|Client.State]] (method: defines_method) — *State returns the explicit connection/synchronization lifecycle state.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCCContext]] (method: defines_method) — *UpdateConfigMapWithOCCContext sends OCC updates bounded by ctx and returns the ACKed version and server epoch.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCCMeta]] (method: defines_method) — *UpdateConfigMapWithOCCMeta sends OCC updates within DefaultRequestTimeout and returns committed version and epoch.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCC]] (method: defines_method) — *UpdateConfigMapWithOCC sends updates to the server with an expected version for Optimistic Concurrency Control.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMap]] (method: defines_method) — *UpdateConfigMap sends a specific configuration map to the server and waits for ACK.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfig]] (method: defines_method) — *UpdateConfig sends the entire current live configuration to the server.*
- [[distributed-config/src/network/client.go.md|Client.Watch]] (method: defines_method) — *and re-synchronizes authoritative state on reconnect without calling Receive() directly.*
- [[distributed-config/src/network/client.go.md|Client.connect]] (method: defines_method) — *connect establishes the connection, completes the auto-hello handshake, and starts the sole per-connection reader loop.*
- [[distributed-config/src/network/client.go.md|Client.currentConn]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.detachConn]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.effectiveTimeout]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.isClosing]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.readLoop]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.requestSyncContext]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.request]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.signalReconnect]] (method: defines_method)
- [[distributed-config/src/network/client.go.md|Client.triggerFullRefresh]] (method: defines_method) — *triggerFullRefresh schedules a single-flight bounded FullRefresh in the background.*
- [[distributed-config/src/network/client.go.md|ClientState.String]] (method: defines_method) — *String returns the canonical string label for ClientState.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.GetLastSeenVersion]] (method: calls) — *GetLastSeenVersion returns the last seen server revision lock-free via atomic load.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.HandleOutgoingWithRequestID]] (method: calls) — *HandleOutgoingWithRequestID builds an outgoing protobuf envelope carrying OCC version and request_id.*
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.SetOnGapDetected]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|ConfigProtoHandler.handleIncoming]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|NewConfigHandler]] (function: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Debug]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Logon]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Logout]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Warning]] (method: calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (same_package)
- [[distributed-config/src/network/request_router.go.md|generateClientPrefix]] (function: calls) — *on every RPC without invoking crypto/rand syscalls on the hot path.*
- [[distributed-config/src/network/request_router.go.md|requestRouter.deliver]] (method: calls)
- [[distributed-config/src/network/request_router.go.md|requestRouter.failAll]] (method: calls)
- [[distributed-config/src/network/request_router.go.md|requestRouter.failForConn]] (method: calls)
- [[distributed-config/src/network/request_router.go.md|requestRouter.nextID]] (method: calls)
- [[distributed-config/src/network/request_router.go.md|requestRouter.register]] (method: calls)
- [[distributed-config/src/network/request_router.go.md|requestRouter.remove]] (method: calls)
- [[distributed-config/src/network/request_router.go.md|request_router.go]] (same_package)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Load]] (method: calls)
- [[safe-socket/src/models/hybrid_timeout.go.md|IsDockerRuntime]] (function: calls) — *IsDockerRuntime detects containerized execution strictly from DOCKER_ENV=true.*
- [[safe-socket/src/models/hybrid_timeout.go.md|NewHybridSocketConfig]] (function: calls) — *NewHybridSocketConfig constructs a SocketConfig pre-populated with hybrid transport/mode timeouts.*
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout_test.go.md|hybrid_timeout_test.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (calls)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (imports)
- [[distributed-config/src/network/client.go.md|Client.Close]] (method: belongs_to) — *Close cancels pending requests, closes the active socket, and awaits reader/supervisor exit.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCCContext]] (method: belongs_to) — *DeleteKeysWithOCCContext sends OCC deletions bounded by ctx and returns the ACKed version and server epoch.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCCMeta]] (method: belongs_to) — *DeleteKeysWithOCCMeta sends OCC deletions within DefaultRequestTimeout and returns committed version and epoch.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeysWithOCC]] (method: belongs_to) — *DeleteKeysWithOCC sends a deletion request with expected version for OCC validation.*
- [[distributed-config/src/network/client.go.md|Client.DeleteKeys]] (method: belongs_to) — *DeleteKeys sends a deletion request for specific section keys to the server and waits for ACK.*
- [[distributed-config/src/network/client.go.md|Client.FullRefreshContext]] (method: belongs_to) — *FullRefreshContext explicitly requests the full configuration snapshot bounded by ctx.*
- [[distributed-config/src/network/client.go.md|Client.FullRefresh]] (method: belongs_to) — *FullRefresh explicitly requests the full configuration from the server within DefaultRequestTimeout.*
- [[distributed-config/src/network/client.go.md|Client.GetConfigContext]] (method: belongs_to) — *GetConfigContext fetches a full configuration snapshot bounded by ctx.*
- [[distributed-config/src/network/client.go.md|Client.GetConfig]] (method: belongs_to) — *GetConfig fetches configuration from the server within DefaultRequestTimeout.*
- [[distributed-config/src/network/client.go.md|Client.GetVersion]] (method: belongs_to) — *GetVersion returns the last seen server configuration version.*
- [[distributed-config/src/network/client.go.md|Client.IsConnected]] (method: belongs_to) — *IsConnected returns true if the client currently has an active socket connection.*
- [[distributed-config/src/network/client.go.md|Client.IsReadyForMutation]] (method: belongs_to) — *IsReadyForMutation returns true when connected and (if sync is required) synchronized with server state.*
- [[distributed-config/src/network/client.go.md|Client.IsSynchronized]] (method: belongs_to) — *IsSynchronized returns true when the active connection has completed authoritative snapshot sync.*
- [[distributed-config/src/network/client.go.md|Client.RequireSync]] (method: belongs_to) — *RequireSync enforces that remote mutations require an active synchronized snapshot.*
- [[distributed-config/src/network/client.go.md|Client.State]] (method: belongs_to) — *State returns the explicit connection/synchronization lifecycle state.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCCContext]] (method: belongs_to) — *UpdateConfigMapWithOCCContext sends OCC updates bounded by ctx and returns the ACKed version and server epoch.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCCMeta]] (method: belongs_to) — *UpdateConfigMapWithOCCMeta sends OCC updates within DefaultRequestTimeout and returns committed version and epoch.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCC]] (method: belongs_to) — *UpdateConfigMapWithOCC sends updates to the server with an expected version for Optimistic Concurrency Control.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMap]] (method: belongs_to) — *UpdateConfigMap sends a specific configuration map to the server and waits for ACK.*
- [[distributed-config/src/network/client.go.md|Client.UpdateConfig]] (method: belongs_to) — *UpdateConfig sends the entire current live configuration to the server.*
- [[distributed-config/src/network/client.go.md|Client.Watch]] (method: belongs_to) — *and re-synchronizes authoritative state on reconnect without calling Receive() directly.*
- [[distributed-config/src/network/client.go.md|Client.connect]] (method: belongs_to) — *connect establishes the connection, completes the auto-hello handshake, and starts the sole per-connection reader loop.*
- [[distributed-config/src/network/client.go.md|Client.currentConn]] (method: belongs_to)
- [[distributed-config/src/network/client.go.md|Client.detachConn]] (method: belongs_to)
- [[distributed-config/src/network/client.go.md|Client.effectiveTimeout]] (method: belongs_to)
- [[distributed-config/src/network/client.go.md|Client.isClosing]] (method: belongs_to)
- [[distributed-config/src/network/client.go.md|Client.readLoop]] (method: belongs_to)
- [[distributed-config/src/network/client.go.md|Client.requestSyncContext]] (method: belongs_to)
- [[distributed-config/src/network/client.go.md|Client.request]] (method: belongs_to)
- [[distributed-config/src/network/client.go.md|Client.signalReconnect]] (method: belongs_to)
- [[distributed-config/src/network/client.go.md|Client.triggerFullRefresh]] (method: belongs_to) — *triggerFullRefresh schedules a single-flight bounded FullRefresh in the background.*
- [[distributed-config/src/network/client.go.md|ClientState.String]] (method: belongs_to) — *String returns the canonical string label for ClientState.*
- [[distributed-config/src/network/client.go.md|ClientState]] (struct: belongs_to) — *ClientState distinguishes transport connectivity from authoritative snapshot synchronization.*
- [[distributed-config/src/network/client.go.md|ClientState]] (struct: defines_method) — *ClientState distinguishes transport connectivity from authoritative snapshot synchronization.*
- [[distributed-config/src/network/client.go.md|Client]] (struct: belongs_to) — *Client provides a multiplexed, single-reader interface to config-server.*
- [[distributed-config/src/network/client.go.md|Client]] (struct: defines_method) — *Client provides a multiplexed, single-reader interface to config-server.*
- [[distributed-config/src/network/client.go.md|DefaultRequestTimeout]] (constant: belongs_to)
- [[distributed-config/src/network/client.go.md|NewClient]] (function: belongs_to) — *NewClient creates a new Config Client, connects to config-server, and starts its single reader loop.*
- [[distributed-config/src/network/client.go.md|NewDisconnectedClient]] (function: belongs_to) — *without requiring an immediate open TCP socket on cold startup.*
- [[distributed-config/src/network/client.go.md|StateClosing]] (constant: belongs_to)
- [[distributed-config/src/network/client.go.md|StateConnected]] (constant: belongs_to)
- [[distributed-config/src/network/client.go.md|StateDisconnected]] (constant: belongs_to)
- [[distributed-config/src/network/client.go.md|StateSynchronized]] (constant: belongs_to)
- [[distributed-config/src/network/client.go.md|extractLocalTLSForClient]] (function: belongs_to)
- [[distributed-config/src/network/client.go.md|reconnectWarnInterval]] (constant: belongs_to)
- [[distributed-config/src/network/client.go.md|resolveRequestTimeout]] (function: belongs_to)
- [[distributed-config/src/network/network_resilience_test.go.md|network_resilience_test.go]] (calls)
- [[distributed-config/src/network/network_resilience_test.go.md|network_resilience_test.go]] (same_package)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (calls)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (same_package)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (same_package)
- [[distributed-config/src/network/request_router.go.md|request_router.go]] (calls)
- [[distributed-config/src/network/request_router.go.md|request_router.go]] (same_package)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (calls)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (imports)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (imports)
<!-- SYNC:END -->
