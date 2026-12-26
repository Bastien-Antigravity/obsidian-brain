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
Automatically generated mirror for `safe-socket/safesock/rust/src/lib.rs`.

> **Essential Process**:
> Rust wrapper crate for safe-socket, providing idiomatic Rust types, RAII handle lifecycle (Drop), cached FFI symbol resolution, dynamic ReceiveAlloc, and 3-state write outcome semantics over libsafesocket.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SocketHandleBase.receive_alloc]] (method: calls)
- [[safe-socket/safesock/rust/src/lib.rs.md|AllocBufferGuard.drop]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.accept]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.close]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.listen]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.new]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.open]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.receive]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.receive_alloc]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.send]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.send_with_outcome]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.set_deadline]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.set_idle_timeout]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.close]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.receive]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.receive_alloc]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.send]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.send_with_outcome]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.set_deadline]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.set_idle_timeout]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketWriteError.fmt]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketConfig.default]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.close]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.drop]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.receive]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.receive_alloc]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.receive_bounded]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.send_with_outcome]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.set_deadline]] (method: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.set_idle_timeout]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[safe-socket/safesock/rust/src/lib.rs.md|AllocBufferGuard.drop]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|AllocBufferGuard]] (struct: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|AllocBufferGuard]] (struct: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|LoadedLibrary]] (struct: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.accept]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.close]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.listen]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.new]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.open]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.receive]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.receive_alloc]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.send]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.send_with_outcome]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.set_deadline]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket.set_idle_timeout]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.close]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.receive]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.receive_alloc]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.send]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.send_with_outcome]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.set_deadline]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection.set_idle_timeout]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection]] (struct: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketConnection]] (struct: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketWriteError.fmt]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketWriteError]] (struct: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocketWriteError]] (struct: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket]] (struct: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SafeSocket]] (struct: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketConfig.default]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketConfig]] (struct: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketConfig]] (struct: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.close]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.drop]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.receive]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.receive_alloc]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.receive_bounded]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.send_with_outcome]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.set_deadline]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle.set_idle_timeout]] (method: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle]] (struct: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|SocketHandle]] (struct: defines_method)
- [[safe-socket/safesock/rust/src/lib.rs.md|WriteStatus]] (enum: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|default_lib_path]] (function: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|get_or_load_library]] (function: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|read_last_error]] (function: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|test_abi_echo_negative_length_and_empty_send]] (function: belongs_to)
- [[safe-socket/safesock/rust/src/lib.rs.md|test_receive_alloc_large_frame_and_cached_symbols]] (function: belongs_to)
<!-- SYNC:END -->
