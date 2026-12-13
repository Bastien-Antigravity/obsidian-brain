---
source: safe-socket/src/transports/benchmark_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
<<<<<<< HEAD
last_sync: 2026-12-02T18:15:10.733123
=======
last_sync: 2026-11-29T15:48:57.600035
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
---

# Mirror: benchmark_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/transports/benchmark_test.go`.

> **Essential Process**:
> Reproducible throughput and memory allocation benchmarks (-benchmem) for FramedTCPSocket (small zero-alloc stack frames vs. large scatter-gather frames) and ShmTransport ring-buffer IPC.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls) — *Check Buffer Size BEFORE consuming header*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/shm_client.go.md|ConnectShm]] (function: calls)
- [[safe-socket/src/transports/shm_client.go.md|shm_client.go]] (same_package)
- [[safe-socket/src/transports/shm_server.go.md|ListenShm]] (function: calls) — *ListenShm creates (or opens) the SHM file with default 0600 permissions and prepares it for a client.*
- [[safe-socket/src/transports/shm_server.go.md|shm_server.go]] (same_package)
- [[safe-socket/src/transports/udp_server.go.md|UdpListener.Accept]] (method: calls)
- [[safe-socket/src/transports/udp_server.go.md|udp_server.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/benchmark_test.go.md|BenchmarkFramedTCP_LargeFrameThroughput]] (function: belongs_to) — *BenchmarkFramedTCP_LargeFrameThroughput measures throughput for 32KB frames.*
- [[safe-socket/src/transports/benchmark_test.go.md|BenchmarkFramedTCP_SmallFrameZeroAlloc]] (function: belongs_to) — *on FramedTCPSocket.Write and FramedTCPSocket.Read for payloads <= 508 bytes.*
- [[safe-socket/src/transports/benchmark_test.go.md|BenchmarkSHM_Throughput]] (function: belongs_to) — *BenchmarkSHM_Throughput measures point-to-point shared memory ring buffer throughput.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
