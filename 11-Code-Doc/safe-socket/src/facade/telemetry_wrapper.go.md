---
source: safe-socket/src/facade/telemetry_wrapper.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-11-07 14:41:19.468328
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: telemetry_wrapper.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/facade/telemetry_wrapper.go`.

> **Essential Process**:
> Provides a distinct, lock-free atomic switchable telemetry wrapper for safe-socket TransportConnections to track real-time inter-service connections and segregated frame channels (data frames vs heartbeats vs control frames) with zero overhead when disabled and non-blocking, panic-safe dispatch.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Close]] (method: defines_method) — *Close closes the underlying transport and atomically emits a disconnect event once if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessageBounded]] (method: defines_method) — *ReadMessageBounded reads a complete frame bounded by maxBytes where supported and records inbound metrics.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessage]] (method: defines_method) — *ReadMessage reads a complete frame from the underlying transport and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Read]] (method: defines_method) — *Read proxies stream reads and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Stats]] (method: defines_method) — *Stats returns the current atomic counters for bytes and frames on this connection.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Write]] (method: defines_method) — *Write proxies data to the underlying transport and atomically records outbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.recordReadMessage]] (method: defines_method)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|DroppedTelemetryEvents]] (function: belongs_to) — *DroppedTelemetryEvents returns the total count of telemetry events dropped due to queue saturation.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|FlushTelemetry]] (function: belongs_to) — *timeout expires. Returns true if the barrier was acknowledged within timeout.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|IsTelemetryEnabled]] (function: belongs_to) — *IsTelemetryEnabled atomically returns whether real-time connection tracking is active.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|NewTelemetryConnection]] (function: belongs_to) — *NewTelemetryConnection wraps a TransportConnection in a lock-free switchable telemetry decorator.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|ProcessedTelemetryEvents]] (function: belongs_to) — *ProcessedTelemetryEvents returns the total count of telemetry events processed by the hook callback.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|SetTelemetryEnabled]] (function: belongs_to) — *SetTelemetryEnabled atomically enables or disables real-time connection tracking.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|SetTelemetryHook]] (function: belongs_to) — *exert queue backpressure and cause oldest/incoming telemetry drops without blocking I/O.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Close]] (method: belongs_to) — *Close closes the underlying transport and atomically emits a disconnect event once if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessageBounded]] (method: belongs_to) — *ReadMessageBounded reads a complete frame bounded by maxBytes where supported and records inbound metrics.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessage]] (method: belongs_to) — *ReadMessage reads a complete frame from the underlying transport and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Read]] (method: belongs_to) — *Read proxies stream reads and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Stats]] (method: belongs_to) — *Stats returns the current atomic counters for bytes and frames on this connection.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Write]] (method: belongs_to) — *Write proxies data to the underlying transport and atomically records outbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.recordReadMessage]] (method: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection]] (struct: belongs_to) — *TelemetryConnection decorates a TransportConnection with lock-free atomic telemetry.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection]] (struct: defines_method) — *TelemetryConnection decorates a TransportConnection with lock-free atomic telemetry.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryEventAccept]] (constant: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryEventConnect]] (constant: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryEventDisconnect]] (constant: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryEventRead]] (constant: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryEventType]] (struct: belongs_to) — *TelemetryEventType categorizes the lifecycle or I/O event on a safe-socket connection.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryEventWrite]] (constant: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryEvent]] (struct: belongs_to) — *TelemetryEvent represents a single observed connection or segregated frame event.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryHookFunc]] (struct: belongs_to) — *TelemetryHookFunc is the non-blocking callback invoked when telemetry is enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|WrapConnectionWithTelemetry]] (function: belongs_to) — *If telemetry is enabled, it decorates conn with a TelemetryConnection.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|defaultTelemetryQueueSize]] (constant: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|detectChannel]] (function: belongs_to) — *without inspecting application-layer payload bytes.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|emitTelemetryEvent]] (function: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|ensureTelemetryWorker]] (function: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|safeInvokeHook]] (function: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetryItem]] (struct: belongs_to)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetryWorker]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
