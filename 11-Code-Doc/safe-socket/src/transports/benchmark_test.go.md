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
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Accept]] (method: calls) — *and upgrades remote or TLS peers to mTLS while permitting local plaintext peers.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: calls) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|ListenAutoTLS]] (function: calls) — *ListenAutoTLS binds a dual-mode SafeSocket TCP listener with cold-path TLS validation.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_client.go.md|Connect]] (function: calls) — *Connect dialer helper for FramedTCPSocket.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Read]] (method: calls) — *skips 0-length heartbeat frames, and closes the stream fail-closed on incomplete body reads.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: calls) — *can never desynchronize the stream.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls) — *NewFramedTCPSocket wraps conn with a fresh bufio.Reader and applies idle timeout.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/benchmark_test.go.md|BenchmarkAutoTLS_LocalPlaintextLargeFrame]] (function: belongs_to) — *AutoTLSListener local plaintext, verifying direct *net.TCPConn writev(2) zero-copy I/O.*
- [[safe-socket/src/transports/benchmark_test.go.md|BenchmarkFramedTCP_LargeFrameThroughput]] (function: belongs_to) — *BenchmarkFramedTCP_LargeFrameThroughput measures throughput for 32KB frames.*
- [[safe-socket/src/transports/benchmark_test.go.md|BenchmarkFramedTCP_SmallFrameZeroAlloc]] (function: belongs_to) — *on FramedTCPSocket.Write and FramedTCPSocket.Read for payloads <= 508 bytes.*
- [[safe-socket/src/transports/benchmark_test.go.md|BenchmarkSHM_InfiniteWaitThroughput]] (function: belongs_to) — *infinite-wait mode (idleTimeout == 0), confirming zero per-frame time.Now() overhead.*
- [[safe-socket/src/transports/benchmark_test.go.md|BenchmarkSHM_Throughput]] (function: belongs_to) — *BenchmarkSHM_Throughput measures point-to-point shared memory ring buffer throughput.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
