---
source: safe-socket/src/transports/shm_ownership_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-13T17:46:26.380977+00:00
---

# Mirror: shm_ownership_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/transports/shm_ownership_test.go`.

> **Essential Process**:
> Unit tests validating hardened SHM session ownership (0600 file permissions, exclusive atomic client claim rejecting concurrent attaches with ErrShmBusy, zombie PID reclamation with monotonic SessionGen, stale handle invalidation) and UdpListener overflow visibility & idle session reaping.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessage]] (method: calls) — *Automatically skips 0-length heartbeat frames and fails closed on truncated bodies.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: calls) — *can never desynchronize the stream.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: calls) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/shm_client.go.md|ConnectShm]] (function: calls) — *ConnectShm opens the SHM backing file with default 0600 permissions and attaches exclusively.*
- [[safe-socket/src/transports/shm_client.go.md|shm_client.go]] (same_package)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (same_package)
- [[safe-socket/src/transports/udp_connection.go.md|UdpSocket.DroppedPackets]] (method: calls) — *DroppedPackets returns the count of oldest packets dropped due to per-session queue saturation.*
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/shm_ownership_test.go.md|TestShm_DefaultPermissions0600AndExclusiveClientClaim]] (function: belongs_to)
- [[safe-socket/src/transports/shm_ownership_test.go.md|TestShm_ServerFirstStartupRejectsMissingAndDeadServer]] (function: belongs_to)
- [[safe-socket/src/transports/shm_ownership_test.go.md|TestShm_ZombiePIDReclaimAndStaleGenerationInvalidation]] (function: belongs_to)
- [[safe-socket/src/transports/shm_ownership_test.go.md|TestUdpListener_OverflowCounterAndIdleSessionReaping]] (function: belongs_to)
- [[safe-socket/src/transports/shm_ownership_test.go.md|deadPID]] (constant: belongs_to) — *Simulate cli1 crash by replacing its PID with a guaranteed dead PID while leaving StatusConnected*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
