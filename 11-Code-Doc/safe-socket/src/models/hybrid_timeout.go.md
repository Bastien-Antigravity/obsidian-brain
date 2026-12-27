---
source: safe-socket/src/models/hybrid_timeout.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-11-26T19:45:07.094533
---

# Mirror: hybrid_timeout.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/models/hybrid_timeout.go`.

> **Essential Process**:
> Computes transport- and deployment-mode-aware hybrid idle timeouts and adaptive 2.5x heartbeat intervals for safe-socket connections: - SHM (Shared Memory): Infinite wait (Deadline=0, Heartbeat=0) with zero frame overhead. - UDP (Datagrams): Short datagram deadline (5s, Heartbeat=0). - TCP/TLS in Local Native Mode: Server=10m, Client=60s (auto 24s heartbeat). - TCP/TLS in Docker/Bridge Mode: Server=3m, Client=30s (auto 12s heartbeat to keep NAT/conntrack state warm and reap crashed containers rapidly).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[distributed-config/src/network/client.go.md|client.go]] (calls)
- [[distributed-config/src/network/client.go.md|client.go]] (imports)
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (calls)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (calls)
- [[safe-socket/src/factory/socket_factory_test.go.md|socket_factory_test.go]] (calls)
- [[safe-socket/src/models/hybrid_timeout.go.md|DefaultNetworkConnectTimeout]] (constant: belongs_to) — *DefaultNetworkConnectTimeout is the fallback TCP/TLS dial timeout when profile timeout is 0.*
- [[safe-socket/src/models/hybrid_timeout.go.md|DefaultServerShutdownTimeout]] (constant: belongs_to) — *DefaultServerShutdownTimeout bounds graceful connection draining on SocketServer.Close.*
- [[safe-socket/src/models/hybrid_timeout.go.md|DefaultUDPIdleTimeout]] (constant: belongs_to) — *DefaultUDPIdleTimeout bounds single-datagram UDP socket reads/writes.*
- [[safe-socket/src/models/hybrid_timeout.go.md|DockerTCPClientHeartbeat]] (constant: belongs_to) — *DockerTCPClientHeartbeat satisfies the 2.5x safety ratio for DockerTCPClientIdleTimeout.*
- [[safe-socket/src/models/hybrid_timeout.go.md|DockerTCPClientIdleTimeout]] (constant: belongs_to) — *DockerTCPClientIdleTimeout drives a 12s (30s / 2.5) client heartbeat to prevent conntrack eviction.*
- [[safe-socket/src/models/hybrid_timeout.go.md|DockerTCPKeepAlivePeriod]] (constant: belongs_to) — *DockerTCPKeepAlivePeriod sets the OS TCP keepalive interval inside Docker/multi-host bridges.*
- [[safe-socket/src/models/hybrid_timeout.go.md|DockerTCPServerIdleTimeout]] (constant: belongs_to) — *DockerTCPServerIdleTimeout reaps crashed container peers rapidly across Docker bridges/overlays.*
- [[safe-socket/src/models/hybrid_timeout.go.md|IsDockerRuntime]] (function: belongs_to) — *IsDockerRuntime detects containerized execution strictly from DOCKER_ENV=true.*
- [[safe-socket/src/models/hybrid_timeout.go.md|LocalTCPClientHeartbeat]] (constant: belongs_to) — *LocalTCPClientHeartbeat satisfies the 2.5x safety ratio for LocalTCPClientIdleTimeout.*
- [[safe-socket/src/models/hybrid_timeout.go.md|LocalTCPClientIdleTimeout]] (constant: belongs_to) — *LocalTCPClientIdleTimeout drives a 24s (60s / 2.5) client heartbeat on native loopback hosts.*
- [[safe-socket/src/models/hybrid_timeout.go.md|LocalTCPKeepAlivePeriod]] (constant: belongs_to) — *LocalTCPKeepAlivePeriod sets the OS TCP keepalive interval on native local hosts.*
- [[safe-socket/src/models/hybrid_timeout.go.md|LocalTCPServerIdleTimeout]] (constant: belongs_to) — *LocalTCPServerIdleTimeout bounds zombie sockets on native loopback hosts.*
- [[safe-socket/src/models/hybrid_timeout.go.md|MinHeartbeatThresholdLocal]] (constant: belongs_to) — *MinHeartbeatThresholdLocal disables automatic heartbeats below 150ms on local loopback links.*
- [[safe-socket/src/models/hybrid_timeout.go.md|MinHeartbeatThresholdNetwork]] (constant: belongs_to) — *MinHeartbeatThresholdNetwork disables automatic heartbeats below 300ms on network links.*
- [[safe-socket/src/models/hybrid_timeout.go.md|MinHeartbeatThresholdSHM]] (constant: belongs_to) — *MinHeartbeatThresholdSHM disables automatic heartbeats below 50ms on shared memory links.*
- [[safe-socket/src/models/hybrid_timeout.go.md|NewHybridSocketConfig]] (function: belongs_to) — *NewHybridSocketConfig constructs a SocketConfig pre-populated with hybrid transport/mode timeouts.*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveHybridTimeouts]] (function: belongs_to) — *profile/transport name, socket role ("client" or "server"), and deployment mode (isDocker).*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveIsDocker]] (function: belongs_to) — *otherwise falling back to IsDockerRuntime().*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolveRuntimeConfig]] (function: belongs_to) — *factory, SocketClient, and SocketServer.*
- [[safe-socket/src/models/hybrid_timeout.go.md|ResolvedSocketConfig]] (struct: belongs_to) — *configuration derived from SocketProfile, SocketConfig, and deployment environment.*
- [[safe-socket/src/models/hybrid_timeout.go.md|isShmTransportName]] (function: belongs_to)
- [[safe-socket/src/models/hybrid_timeout_test.go.md|hybrid_timeout_test.go]] (calls)
- [[safe-socket/src/models/hybrid_timeout_test.go.md|hybrid_timeout_test.go]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
