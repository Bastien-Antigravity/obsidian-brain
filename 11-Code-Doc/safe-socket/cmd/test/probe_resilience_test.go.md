---
source: safe-socket/cmd/test/probe_resilience_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-10-01 01:10:03.094442
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: probe_resilience_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/cmd/test/probe_resilience_test.go`.

> **Essential Process**:
> Tests server socket resilience against raw TCP health checks and immediate disconnects before protocol initiation.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/cmd/test/identity_test.go.md|MockTransport.Close]] (method: calls)
- [[safe-socket/cmd/test/identity_test.go.md|MockTransport.Write]] (method: calls)
- [[safe-socket/cmd/test/identity_test.go.md|identity_test.go]] (same_package)
- [[safe-socket/safe_socket.go.md|CreateServerWithConfig]] (function: calls) — *CreateServerWithConfig creates a role-segregated ServerSocket with explicit configuration.*
- [[safe-socket/safe_socket.go.md|CreateWithConfig]] (function: calls) — *Use this to set Deadlines or other advanced config options.*
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (imports)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.GetAddr]] (method: calls) — *GetAddr returns the listener's network address, if the server is listening.*
- [[safe-socket/src/models/hybrid_timeout_test.go.md|hybrid_timeout_test.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/cmd/test/probe_resilience_test.go.md|TestHandshakeSlowLorisTimeout]] (function: belongs_to) — *post-handshake runtime Deadline (e.g. 10m).*
- [[safe-socket/cmd/test/probe_resilience_test.go.md|TestTCPInvalidProtocolFailsStrictly]] (function: belongs_to)
- [[safe-socket/cmd/test/probe_resilience_test.go.md|TestTCPProbeResilience]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
