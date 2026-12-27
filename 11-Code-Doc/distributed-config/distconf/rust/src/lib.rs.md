---
microservice: distributed-config
type: note
status: active
tags:
- '#service/distributed-config'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `distributed-config/distconf/rust/src/lib.rs`.

> **Essential Process**:
> Rust wrapper crate for distributed-config, providing safe idiomatic abstractions, error types, configuration accessors, and cached-symbol FFI bindings to libdistconf (C ABI v1) adhering strictly to ADR-002 (Static Loading Law — never dlclose).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/distconf/python/distconf/client.py.md|DistConfig]] (class: calls) — *Python RAII wrapper over the memoized libdistconf C ABI v1 shared library.*
- [[distributed-config/distconf/python/distconf/client.py.md|apply_file_override]] (function: calls)
- [[distributed-config/distconf/python/distconf/client.py.md|get]] (function: calls)
- [[distributed-config/distconf/python/distconf/client.py.md|get_address]] (function: calls)
- [[distributed-config/distconf/python/distconf/client.py.md|get_capability]] (function: calls)
- [[distributed-config/distconf/python/distconf/client.py.md|get_full_config]] (function: calls)
- [[distributed-config/distconf/python/distconf/client.py.md|set]] (function: calls)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfError.fmt]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.abi_version]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.apply_file_override]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.decrypt]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.drop]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_address]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_capability]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_full_config]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_grpc_address]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_rest_address]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.is_valid]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.lookup]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.new]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.on_live_conf_update]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.on_registry_update]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.set]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.share_config]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.sync]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.validate_mandatory_services]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|LoadedLibrary.last_error]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|LoadedLibrary.load]] (method: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|LoadedLibrary.take_c_string]] (method: defines_method)
- [[distributed-config/src/network/proto_handler.go.md|configLoggerProxy.Error]] (method: calls)

### 🔌 Consumers (Inbound)
- [[distributed-config/distconf/rust/build.rs.md|build.rs]] (calls)
- [[distributed-config/distconf/rust/examples/basic_usage.rs.md|basic_usage.rs]] (calls)
- [[distributed-config/distconf/rust/examples/ffi_validation.rs.md|ffi_validation.rs]] (calls)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_ABI_VERSION]] (constant: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_ERR_DECRYPTION_FAILED]] (constant: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_ERR_GENERIC]] (constant: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_ERR_INVALID_HANDLE]] (constant: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_ERR_INVALID_INPUT]] (constant: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_ERR_KEY_NOT_FOUND]] (constant: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_ERR_NETWORK_FAILURE]] (constant: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_ERR_VALIDATION_FAILED]] (constant: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DISTCONF_SUCCESS]] (constant: belongs_to) — *Standardized Error Codes (must match src/cgo_bridge/helpers.h)*
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfError.fmt]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfError]] (struct: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfError]] (struct: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.abi_version]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.apply_file_override]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.decrypt]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.drop]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_address]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_capability]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_full_config]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_grpc_address]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.get_rest_address]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.is_valid]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.lookup]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.new]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.on_live_conf_update]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.on_registry_update]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.set]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.share_config]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.sync]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig.validate_mandatory_services]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig]] (struct: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|DistConfig]] (struct: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|LoadedLibrary.last_error]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|LoadedLibrary.load]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|LoadedLibrary.take_c_string]] (method: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|LoadedLibrary]] (struct: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|LoadedLibrary]] (struct: defines_method)
- [[distributed-config/distconf/rust/src/lib.rs.md|get_lib_path]] (function: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|setup_isolated_config]] (function: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|test_apply_file_override_and_cached_symbols]] (function: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|test_capabilities_and_cache_reuse]] (function: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|test_get_set]] (function: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|test_lifecycle]] (function: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|to_cstring]] (function: belongs_to)
<!-- SYNC:END -->
