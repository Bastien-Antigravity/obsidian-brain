---
microservice: microservice-toolbox
type: note
status: active
tags:
- '#service/microservice-toolbox'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/config/ffi.rs`.

> **Essential Process**:
> Dynamic foreign function interface (FFI) bindings to the CGO libdistconf engine with C ABI v1 version verification and cached symbol pointers. Failure Policy: Returns None if library is absent or fails ABI v1 verification.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|DISTCONF_ABI_VERSION]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|DISTCONF_ERR_KEY_NOT_FOUND]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|DistConfLib]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|get_lib]] (function: belongs_to)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|open_distconf_library]] (function: belongs_to)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|resolve_libdistconf_path]] (function: belongs_to)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|to_rust_string]] (function: belongs_to) — ** `c_ptr` must be a valid, null-terminated C string allocated by `libdistconf`.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (imports)
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (same_package)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|safesock_ffi.rs]] (calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|safesock_ffi.rs]] (imports)
- [[microservice-toolbox/rust/src/notification/client.rs.md|client.rs]] (imports)
<!-- SYNC:END -->
