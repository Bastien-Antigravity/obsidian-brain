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
Automatically generated mirror for `microservice-toolbox/python/microservice_toolbox/config/loader.py`.

> **Essential Process**:
> Initializes a configuration loader following the Microservice Toolbox 'Hierarchy of Truth'. Ensures service settings remain consistent across standalone and production fleets.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/logger/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/logger.py.md|ensure_safe_logger]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/utils/lib_loader.py.md|CALLBACK_TYPE]] (constant: calls) — *Generic callback alias for backward compatibility*
- [[microservice-toolbox/python/microservice_toolbox/utils/lib_loader.py.md|DISTCONF_ERR_KEY_NOT_FOUND]] (constant: calls)
- [[microservice-toolbox/python/microservice_toolbox/utils/lib_loader.py.md|ffi_ptr_to_str]] (function: calls) — *Converts a heap-allocated C string pointer (c_void_p) to str and frees it via library allocator.*
- [[microservice-toolbox/python/microservice_toolbox/utils/lib_loader.py.md|lib_loader.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/utils/lib_loader.py.md|load_libdistconf]] (function: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.deep_merge]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_local]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_service_name]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_version]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.on_live_conf_update]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.share_config]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.validate_unique_ports]] (method: calls)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/python/microservice_toolbox/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/config/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|AppConfig]] (class: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|CONFIG_MODE_LOCAL_ONLY]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|CONFIG_MODE_REMOTE_OPTIONAL]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|CONFIG_MODE_REMOTE_REQUIRED]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|ConfigStatus]] (class: belongs_to) — *Observable configuration authority mode and remote synchronization state.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|REMOTE_SYNC_CONNECTED]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|REMOTE_SYNC_DEGRADED]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|REMOTE_SYNC_DISABLED]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_LIB_UNLOADED]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|__del__]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|__init__]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_apply_cli_overrides]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_apply_file_override]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_bridge_cb]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_get_addr]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_get_distconf_lib]] (function: belongs_to) — *Lazily loads libdistconf on first use while respecting test monkeypatching of loader.lib.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_is_concrete_host]] (function: belongs_to) — *Returns True when val is a non-empty host string without unresolved ${...} templates.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_is_local_only_profile]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_is_own_capability]] (function: belongs_to) — *Returns True when capability matches this process's common.name identity.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_load_from_file]] (function: belongs_to) — *Full merge of all file data into self.data*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_load_public_key]] (function: belongs_to) — *Finds and loads scoped service or fleet public key into self.data['common']['public_key'].*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_read_and_expand_yaml]] (function: belongs_to) — *Helper to read YAML file with environment variable expansion.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|_sync_from_bridge]] (function: belongs_to) — *Pulls the full authoritative configuration snapshot from the Go bridge into self.data.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|close]] (function: belongs_to) — *Releases the underlying DistConf handle.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|common]] (function: belongs_to) — *Provides direct access to the 'common' configuration block.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|decrypt_secret]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|deep_merge]] (function: belongs_to) — *Wrapper around standalone deep_merge for backward compatibility.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_capability]] (function: belongs_to) — *Returns the dictionary for a named capability from the 'capabilities' section.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_config]] (function: belongs_to) — *Retrieves a value from the bridge or local data.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_grpc_listen_addr]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_listen_addr]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_local]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_local_tls_config]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_public_ip]] (function: belongs_to) — *Returns the configured public IP from common.public_ip.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_rest_addr]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_service_name]] (function: belongs_to) — *Returns the configured service name, or empty string when unset.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_status]] (function: belongs_to) — *Returns observable configuration readiness, mode, and remote sync state.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|get_version]] (function: belongs_to) — *Returns the dynamic semantic version of the microservice from VERSION.txt.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|load_config]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|load_config_with_logger]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|lookup]] (function: belongs_to) — *Exact presence lookup distinguishing missing keys (None) from present empty-string values ('').*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|on_live_conf_update]] (function: belongs_to) — *Registers a callback for live configuration updates (Dynamic Fleet Config).*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|on_registry_update]] (function: belongs_to) — *Registers a callback for service registry changes (Service Discovery).*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|on_update]] (function: belongs_to) — *Deprecated: Use on_live_conf_update(). Semantic alias for backward compatibility.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|parse_config_mode]] (function: belongs_to) — *Validates and normalizes an explicit configuration mode string.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|set_logger]] (function: belongs_to) — *Updates the logger after instantiation.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|share_config]] (function: belongs_to) — *Shares service configuration with the ecosystem.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|status]] (function: belongs_to) — *Returns observable configuration readiness, mode, and remote sync state.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|sync]] (function: belongs_to) — *Synchronizes configuration state with the remote Config Server via the bridge.*
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|unmarshal_local]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|validate_unique_ports]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|version]] (function: belongs_to) — *Property alias for get_version().*
- [[microservice-toolbox/python/microservice_toolbox/utils/init.py.md|init.py]] (calls)
- [[microservice-toolbox/python/microservice_toolbox/utils/init.py.md|init.py]] (imports)
<!-- SYNC:END -->
