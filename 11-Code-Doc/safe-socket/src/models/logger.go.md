---
source: safe-socket/src/models/logger.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T18:05:11.117663+00:00
---

# Mirror: logger.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/models/logger.go`.

> **Essential Process**:
> Defines the canonical 11-level Printf-style non-owning Logger contract for safe-socket components, structurally compatible with flexible-logger, universal-logger, distributed-config, and microservice-toolbox loggers.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Critical]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Debug]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Error]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Info]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Logon]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Logout]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Report]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Schedule]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Stream]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Trade]] (method: defines_method)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (imports)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (imports)
- [[safe-socket/src/models/logger.go.md|EnsureSafeLogger]] (function: belongs_to) — *eliminating nil-pointer checks on cold-path logging sites across safe-socket.*
- [[safe-socket/src/models/logger.go.md|Logger]] (interface: belongs_to) — *It intentionally omits Close() because safe-socket borrows—never owns—the logger.*
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Critical]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Debug]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Error]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Info]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Logon]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Logout]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Report]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Schedule]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Stream]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Trade]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger.Warning]] (method: belongs_to)
- [[safe-socket/src/models/logger.go.md|NoOpLogger]] (struct: belongs_to) — *NoOpLogger is a silent discard logger conforming to all 11 canonical levels.*
- [[safe-socket/src/models/logger.go.md|NoOpLogger]] (struct: defines_method) — *NoOpLogger is a silent discard logger conforming to all 11 canonical levels.*
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
