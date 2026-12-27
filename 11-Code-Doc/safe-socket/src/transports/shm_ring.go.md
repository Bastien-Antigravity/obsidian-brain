---
source: safe-socket/src/transports/shm_ring.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T11:28:51.163750
---

# Mirror: shm_ring.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/transports/shm_ring.go`.

> **Essential Process**:
> Defines the SPSC shared-memory ring buffer layout constants, cache-line offsets, wrapped ring read/write primitives, adaptive spin backoff, peer liveness checks, deadline refresh helpers, and ShmAddr net.Addr implementation.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.Network]] (method: defines_method)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: defines_method)
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.isPeerDead]] (method: defines_method)
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.readFromRing]] (method: defines_method) — *readFromRing handles wrapped reads out of ConsumeData.*
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.refreshReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.refreshWriteDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.writeToRing]] (method: defines_method) — *writeToRing handles wrapped writes into ProduceData.*

### 🔌 Consumers (Inbound)
- [[safe-socket/src/facade/reliable_connection_test.go.md|reliable_connection_test.go]] (imports)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (calls)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (same_package)
- [[safe-socket/src/transports/shm_ownership_test.go.md|shm_ownership_test.go]] (calls)
- [[safe-socket/src/transports/shm_ownership_test.go.md|shm_ownership_test.go]] (same_package)
- [[safe-socket/src/transports/shm_ring.go.md|BufferDataSize]] (constant: belongs_to) — *Bidirectional: Two buffers of 32MB each*
- [[safe-socket/src/transports/shm_ring.go.md|DefaultShmFileMode]] (constant: belongs_to) — *DefaultShmFileMode restricts SHM backing files to owner read/write by default.*
- [[safe-socket/src/transports/shm_ring.go.md|MetaSize]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetClientActivity]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetClientPID]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetClientStatus]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetHeadA]] (constant: belongs_to) — *Buffer A (Client -> Server)*
- [[safe-socket/src/transports/shm_ring.go.md|OffsetHeadB]] (constant: belongs_to) — *Buffer B (Server -> Client)*
- [[safe-socket/src/transports/shm_ring.go.md|OffsetServerActivity]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetServerPID]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetServerStatus]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetSessionGen]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetTailA]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|OffsetTailB]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.Network]] (method: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr]] (struct: belongs_to) — *ShmAddr implements net.Addr for Shared Memory.*
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr]] (struct: defines_method) — *ShmAddr implements net.Addr for Shared Memory.*
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.isPeerDead]] (method: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.readFromRing]] (method: belongs_to) — *readFromRing handles wrapped reads out of ConsumeData.*
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.refreshReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.refreshWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport.writeToRing]] (method: belongs_to) — *writeToRing handles wrapped writes into ProduceData.*
- [[safe-socket/src/transports/shm_ring.go.md|ShmTransport]] (struct: defines_method)
- [[safe-socket/src/transports/shm_ring.go.md|StatusConnected]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|StatusConnecting]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|StatusIdle]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|StatusListening]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|TotalSize]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_ring.go.md|shmSpinWait]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
