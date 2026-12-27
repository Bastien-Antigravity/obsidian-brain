---
source: distributed-config/distconf/python/distconf/client.py
workspace: distributed-config
type: code-mirror
status: auto-generated
last_sync: 2026-12-27T14:19:02.677379+00:00
---

# Mirror: client.py

## 📝 Description
Automatically generated mirror for `distributed-config/distconf/python/distconf/client.py`.

> **Essential Process**:
> Memoized ctypes loader and Python client facade for libdistconf (C ABI v1), enforcing ADR-002 Static Loading Law with thread-safe CDLL caching and deterministic DistConf_FreeString cleanup.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/network/request_router.go.md|clientConn.close]] (method: calls)

### 🔌 Consumers (Inbound)
- [[distributed-config/distconf/python/distconf/client.py.md|CALLBACK_TYPE]] (constant: belongs_to) — *Callback type: void (*config_update_cb)(uintptr_t handle, const char* json_data)*
- [[distributed-config/distconf/python/distconf/client.py.md|DistConfig]] (class: belongs_to) — *Python RAII wrapper over the memoized libdistconf C ABI v1 shared library.*
- [[distributed-config/distconf/python/distconf/client.py.md|_LIB_CACHE_LOCK]] (constant: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|__del__]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|__enter__]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|__exit__]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|__init__]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|_bind_libdistconf_signatures]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|_candidate_lib_paths]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|_load_cached_lib]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|_raise_last_error]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|_shared_lib_filename]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|_take_c_string]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|_wrapper]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|abi_version]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|apply_file_override]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|close]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|decrypt]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|get]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|get_address]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|get_capability]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|get_full_config]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|get_grpc_address]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|get_rest_address]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|is_valid]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|lookup]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|on_live_conf_update]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|on_registry_update]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|set]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|share_config]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|sync]] (function: belongs_to)
- [[distributed-config/distconf/python/distconf/client.py.md|validate_mandatory_services]] (function: belongs_to)
- [[distributed-config/distconf/rust/src/lib.rs.md|lib.rs]] (calls)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
