---
microservice: safe-socket
type: note
status: active
tags:
- '#service/safe-socket'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `safe-socket/src/facade/heartbeat_connection.go`.

> **Essential Process**:
> Wraps a TransportConnection decorator to periodically dispatch zero-length heartbeat frames, keeping TCP/TLS/SHM connections alive and failing fast upon transport partition.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.Close]] (method: defines_method)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.ReadMessageBounded]] (method: defines_method)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.ReadMessage]] (method: defines_method)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.Read]] (method: defines_method)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.SetIdleTimeout]] (method: defines_method)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.Write]] (method: defines_method)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.setMinThreshold]] (method: defines_method)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.start]] (method: defines_method)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Close]] (method: calls) — *Close closes the underlying transport and atomically emits a disconnect event once if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessageBounded]] (method: calls) — *ReadMessageBounded reads a complete frame bounded by maxBytes where supported and records inbound metrics.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessage]] (method: calls) — *ReadMessage reads a complete frame from the underlying transport and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Read]] (method: calls) — *Read proxies stream reads and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Write]] (method: calls) — *Write proxies data to the underlying transport and atomically records outbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetry_wrapper.go]] (same_package)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.Close]] (method: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.ReadMessageBounded]] (method: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.ReadMessage]] (method: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.Read]] (method: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.SetIdleTimeout]] (method: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.Write]] (method: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.setMinThreshold]] (method: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection.start]] (method: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection]] (struct: belongs_to) — *Close() and SetIdleTimeout() deterministically await ticker goroutine exit.*
- [[safe-socket/src/facade/heartbeat_connection.go.md|HeartbeatConnection]] (struct: defines_method) — *Close() and SetIdleTimeout() deterministically await ticker goroutine exit.*
- [[safe-socket/src/facade/heartbeat_connection.go.md|NewHeartbeatConnection]] (function: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|WrapConnectionWithHeartbeat]] (function: belongs_to) — *active heartbeat links in a configured HeartbeatConnection otherwise.*
- [[safe-socket/src/facade/heartbeat_connection.go.md|hasSerializedFrameWrite]] (function: belongs_to)
- [[safe-socket/src/facade/heartbeat_connection.go.md|serializedFrameWriter]] (interface: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (calls)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (same_package)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (calls)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (same_package)
<!-- SYNC:END -->
