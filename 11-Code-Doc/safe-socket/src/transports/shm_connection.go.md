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
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.refreshReadDeadline]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.refreshWriteDeadline]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (same_package)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Close]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ImplementsSerializedFrameWrite]] (method: defines_method) — *length-prefixed frames under writeMu, avoiding redundant outer write mutexes.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.LocalAddr]] (method: defines_method) — *LocalAddr returns the local network address (SHM pseudo-address).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ReadMessageBounded]] (method: defines_method) — *returning io.ErrShortBuffer before consuming the frame or allocating a buffer if larger.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ReadMessage]] (method: defines_method) — *ReadMessage for SHM reads exactly one frame into a newly allocated buffer.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Read]] (method: defines_method) — *Read (Consumer Role) reads a framed payload into the caller's slice p.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.RemoteAddr]] (method: defines_method) — *RemoteAddr returns the remote network address (SHM pseudo-address).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetIdleTimeout]] (method: defines_method) — *SetIdleTimeout updates the internal idle timeout atomically and refreshes current deadlines.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetReadDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetWriteDeadline]] (method: defines_method)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Write]] (method: defines_method) — *Write (Producer Role, synchronized across goroutines within this process).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.newSessionHandle]] (method: defines_method) — *without owning the underlying File/MMap unmap lifecycle.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFrameBounded]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/transports/shm_connection.go.md|NewShmTransport]] (function: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Close]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ImplementsSerializedFrameWrite]] (method: belongs_to) — *length-prefixed frames under writeMu, avoiding redundant outer write mutexes.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.LocalAddr]] (method: belongs_to) — *LocalAddr returns the local network address (SHM pseudo-address).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ReadMessageBounded]] (method: belongs_to) — *returning io.ErrShortBuffer before consuming the frame or allocating a buffer if larger.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.ReadMessage]] (method: belongs_to) — *ReadMessage for SHM reads exactly one frame into a newly allocated buffer.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Read]] (method: belongs_to) — *Read (Consumer Role) reads a framed payload into the caller's slice p.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.RemoteAddr]] (method: belongs_to) — *RemoteAddr returns the remote network address (SHM pseudo-address).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetIdleTimeout]] (method: belongs_to) — *SetIdleTimeout updates the internal idle timeout atomically and refreshes current deadlines.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetReadDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.SetWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.Write]] (method: belongs_to) — *Write (Producer Role, synchronized across goroutines within this process).*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.newSessionHandle]] (method: belongs_to) — *without owning the underlying File/MMap unmap lifecycle.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport.readFrameBounded]] (method: belongs_to)
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport]] (struct: belongs_to) — *ShmTransport implements a Shared Memory Ring Buffer transport.*
- [[safe-socket/src/transports/shm_connection.go.md|ShmTransport]] (struct: defines_method) — *ShmTransport implements a Shared Memory Ring Buffer transport.*
<!-- SYNC:END -->
