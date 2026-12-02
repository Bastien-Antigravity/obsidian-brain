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
Automatically generated mirror for `safe-socket/cmd/test/heartbeat_audit_test.go`.

> **Essential Process**:
> Integration audit verifying that background heartbeats keep idle connections alive across TCP, UDP, and SHM transports.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/cmd/test/factory_test.go.md|factory_test.go]] (same_package)
- [[safe-socket/cmd/test/factory_test.go.md|freeTCPAddr]] (function: calls)
- [[safe-socket/cmd/test/factory_test.go.md|freeUDPAddr]] (function: calls)
- [[safe-socket/cmd/test/identity_test.go.md|MockTransport.Close]] (method: calls)
- [[safe-socket/cmd/test/identity_test.go.md|identity_test.go]] (same_package)
- [[safe-socket/src/factory/socket_factory_test.go.md|socket_factory_test.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout_test.go.md|hybrid_timeout_test.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/cmd/test/heartbeat_audit_test.go.md|TestHeartbeatAudit]] (function: belongs_to) — *TestHeartbeatAudit verifies that heartbeats prevent idle timeouts across all transports.*
<!-- SYNC:END -->
