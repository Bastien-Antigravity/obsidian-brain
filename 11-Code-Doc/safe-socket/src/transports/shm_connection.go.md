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
Automatically generated mirror for `safe-socket/src/transports/shm_connection.go`.

> **Essential Process**:
> Implements lock-free single-producer single-consumer (SPSC) shared memory (SHM) ring buffers via memory-mapped files (mmap) with producer/consumer synchronization and adaptive spin-sleep backoff for ultra-low latency IPC.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/transports/shm_connection.go.md|ShmAddr.Network]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmAddr.String]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Close]] (method: defines_method)
<<<<<<< HEAD
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.LocalAddr]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ReadMessage]] (method: defines_method) — *2. Write Data*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Read]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.RemoteAddr]] (method: defines_method)
=======
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.LocalAddr]] (method: defines_method) — *LocalAddr returns the local network address (SHM pseudo-address).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ReadMessage]] (method: defines_method) — *ReadMessage for SHM reads exactly one frame into a newly allocated buffer.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Read]] (method: defines_method) — *Read (Consumer Role) reads a framed payload into the caller's slice p.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.RemoteAddr]] (method: defines_method) — *RemoteAddr returns the remote network address (SHM pseudo-address).*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetIdleTimeout]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetWriteDeadline]] (method: defines_method)
<<<<<<< HEAD
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Write]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.newSessionHandle]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFrame]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFromRing]] (method: defines_method)
=======
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Write]] (method: defines_method) — *Write (Producer Role, synchronized across goroutines within this process).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.newSessionHandle]] (method: defines_method) — *without owning the underlying File/MMap unmap lifecycle.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFrame]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFromRing]] (method: defines_method) — *readFromRing is a helper to handle wrapped reads.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.refreshReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.refreshWriteDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.writeToRing]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (calls)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (same_package)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (calls)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (same_package)
- [[safe-socket/src/transports/heartbeat_test.go.md|heartbeat_test.go]] (calls)
- [[safe-socket/src/transports/heartbeat_test.go.md|heartbeat_test.go]] (same_package)
- [[safe-socket/src/transports/oom_test.go.md|oom_test.go]] (calls)
- [[safe-socket/src/transports/oom_test.go.md|oom_test.go]] (same_package)
- [[safe-socket/src/transports/shm_client.go.md|shm_client.go]] (calls)
- [[safe-socket/src/transports/shm_client.go.md|shm_client.go]] (same_package)
- [[safe-socket/src/transports/shm_connection.go.md|BufferDataSize]] (constant: belongs_to) — *[1024-...] : Ring Data Buffers (Buffer A then Buffer B)*
- [[safe-socket/src/transports/shm_connection.go.md|MetaSize]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|NewShmTransport]] (function: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|OffsetClientActivity]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|OffsetClientStatus]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|OffsetHeadA]] (constant: belongs_to) — *Metadata Offsets (128-byte aligned to avoid false sharing on Apple Silicon & x86_64)*
- [[safe-socket/src/transports/shm_connection.go.md|OffsetHeadB]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|OffsetServerActivity]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|OffsetServerStatus]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|OffsetTailA]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|OffsetTailB]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmAddr.Network]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmAddr.String]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmAddr]] (struct: belongs_to) — *ShmAddr implements net.Addr for Shared Memory.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmAddr]] (struct: defines_method) — *ShmAddr implements net.Addr for Shared Memory.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Close]] (method: belongs_to)
<<<<<<< HEAD
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.LocalAddr]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ReadMessage]] (method: belongs_to) — *2. Write Data*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Read]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.RemoteAddr]] (method: belongs_to)
=======
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.LocalAddr]] (method: belongs_to) — *LocalAddr returns the local network address (SHM pseudo-address).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ReadMessage]] (method: belongs_to) — *ReadMessage for SHM reads exactly one frame into a newly allocated buffer.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Read]] (method: belongs_to) — *Read (Consumer Role) reads a framed payload into the caller's slice p.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.RemoteAddr]] (method: belongs_to) — *RemoteAddr returns the remote network address (SHM pseudo-address).*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetIdleTimeout]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetWriteDeadline]] (method: belongs_to)
<<<<<<< HEAD
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Write]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.newSessionHandle]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFrame]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFromRing]] (method: belongs_to)
=======
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Write]] (method: belongs_to) — *Write (Producer Role, synchronized across goroutines within this process).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.newSessionHandle]] (method: belongs_to) — *without owning the underlying File/MMap unmap lifecycle.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFrame]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFromRing]] (method: belongs_to) — *readFromRing is a helper to handle wrapped reads.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.refreshReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.refreshWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.writeToRing]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport]] (struct: belongs_to) — *ShmTransport implements a Shared Memory Ring Buffer transport.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport]] (struct: defines_method) — *ShmTransport implements a Shared Memory Ring Buffer transport.*
- [[safe-socket/src/transports/shm_connection.go.md|StatusConnected]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|StatusIdle]] (constant: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|StatusListening]] (constant: belongs_to)
<<<<<<< HEAD
- [[safe-socket/src/transports/shm_connection.go.md|TotalSize]] (constant: belongs_to) — *Bidirectional: Two buffers of 32MB each*
=======
- [[safe-socket/src/transports/shm_connection.go.md|TotalSize]] (constant: belongs_to)
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[safe-socket/src/transports/shm_connection.go.md|shmSpinWait]] (function: belongs_to)
- [[safe-socket/src/transports/shm_server.go.md|shm_server.go]] (calls)
- [[safe-socket/src/transports/shm_server.go.md|shm_server.go]] (same_package)
- [[safe-socket/src/transports/udp_server.go.md|udp_server.go]] (calls)
- [[safe-socket/src/transports/udp_server.go.md|udp_server.go]] (same_package)
- [[safe-socket/src/transports/zombie_test.go.md|zombie_test.go]] (calls)
- [[safe-socket/src/transports/zombie_test.go.md|zombie_test.go]] (same_package)
<!-- SYNC:END -->
