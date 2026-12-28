---
source: microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-16T06:50:16.210867+00:00
---

# Mirror: safesock_ffi.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs`.

> **Essential Process**:
> Dynamic FFI bridge to libsafesocket for Rust conn_manager, providing framed SafeSocket connections with X.509 TLS/mTLS parity across Go, Python, Rust, and C++.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketDialConfig]] (struct: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.close]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.send_with_outcome]] (method: calls)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|ffi.rs]] (imports)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|get_lib]] (function: calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|FreeGuard<'_>.drop]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.close]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.connect]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.drop]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.read_last_error]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.receive]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.send]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.send_with_outcome]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|connection.rs]] (calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|connection.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|connection.rs]] (same_package)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (calls)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (same_package)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|FfiWriteError]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|FreeGuard<'_>.drop]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|FreeGuard<'_>]] (struct: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|FreeGuard]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SAFE_SOCKET_ABI_VERSION]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.close]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.connect]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.drop]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.read_last_error]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.receive]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.send]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.send_with_outcome]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle]] (struct: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketDialConfig]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketLib]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|WriteStatus]] (enum: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|get_lib]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|normalize_transport_profile]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|resolve_libsafesocket_path]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|set_telemetry_enabled]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
