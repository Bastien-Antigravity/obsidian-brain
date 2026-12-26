---
source: safe-socket/src/interfaces/logger_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-10-01 01:10:03.294413
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: logger_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/interfaces/logger_test.go`.

> **Essential Process**:
> Unit tests for the 11-level non-owning Logger contract, zero-allocation EnsureSafeLogger singleton, and SocketConfig drop-in logger injection.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/heartbeat_connection.go.md|heartbeat_connection.go]] (imports)
- [[safe-socket/src/facade/socket_client.go.md|NewSocketClient]] (function: calls)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (imports)
- [[safe-socket/src/facade/socket_server.go.md|NewSocketServer]] (function: calls) — *NewSocketServer creates a new instance of SocketServer.*
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (imports)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Close]] (method: calls) — *Close closes the underlying transport and atomically emits a disconnect event once if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetry_wrapper.go]] (imports)
- [[safe-socket/src/interfaces/logger.go.md|EnsureSafeLogger]] (function: calls) — *EnsureSafeLogger returns a zero-allocation NoOpLogger singleton if l is nil.*
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Close]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Critical]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Debug]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Error]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Info]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Logon]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Logout]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Report]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Schedule]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Stream]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Trade]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Warning]] (method: defines_method)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.record]] (method: defines_method)
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Critical]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Debug]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Error]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Info]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Logon]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Logout]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Report]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Schedule]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Stream]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Trade]] (method: calls)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Warning]] (method: calls)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpHelloClientProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpHelloServerProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|base_profile.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/telemetry_wrapper_test.go.md|telemetry_wrapper_test.go]] (imports)
- [[safe-socket/src/interfaces/logger_test.go.md|TestEnsureSafeLogger_All11CanonicalLevelsVariadic]] (function: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|TestEnsureSafeLogger_NormalFallback]] (function: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|TestSocketConfig_DropInLoggerNoCloseMixedConcern]] (function: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Close]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Critical]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Debug]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Error]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Info]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Logon]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Logout]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Report]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Schedule]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Stream]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Trade]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.Warning]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger.record]] (method: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger]] (struct: belongs_to)
- [[safe-socket/src/interfaces/logger_test.go.md|recordingLogger]] (struct: defines_method)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
