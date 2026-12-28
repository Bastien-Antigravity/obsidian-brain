---
source: microservice-toolbox/rust/src/teleremote/client.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-09-18 19:06:08.572273
microservice: microservice-toolbox
tags:
- '#service/microservice-toolbox'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: client.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/teleremote/client.rs`.

> **Essential Process**:
> Client facade connecting Rust services to the central tele-remote Telegram bot via gRPC.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|Action]] (class: calls) — *Action defines a single interactive element in the Telegram UI.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|configure_from_app_config]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|generate_menu_json]] (function: calls) — *Returns the structured JSON representation of the action tree.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_local_tls]] (function: calls) — *Configures service-private X.509 TLS/mTLS file paths from the local: section.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_tls_policy]] (function: calls) — *Configures local/remote-aware TLS enforcement.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.bridge_handle]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.decrypt_secret]] (method: calls) — *Uses the hardened distributed-config engine for cross-language consistency.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.decrypt_secret_by_handle]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_capability]] (method: calls) — *Resolves a capability block as JSON via CGO bridge or local YAML tree.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_capability_by_handle]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_grpc_listen_addr]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_listen_addr]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_local_tls_config]] (method: calls) — *Precedence: `local.<service_key>.tls` (exact, then '-'/'_' normalized) -> `local.tls`.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_rest_addr]] (method: calls) — *Resolves the REST Management address for a capability.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_service_name]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.on_live_conf_update]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig]] (struct: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|ConfigMode.as_str]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|ConfigStatus.default]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.get_next_delay]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_critical]] (method: calls) — *Infinite retries, aggressive backoff.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (imports)
- [[microservice-toolbox/rust/src/network/tls.rs.md|build_client_endpoint]] (function: calls) — *Builds a tonic transport Endpoint with TLS/mTLS or plaintext according to target locality and policy.*
- [[microservice-toolbox/rust/src/network/tls.rs.md|normalize_tls_mode]] (function: calls) — *Canonicalizes a TLS policy mode string, defaulting empty values to "auto".*
- [[microservice-toolbox/rust/src/network/tls.rs.md|tls.rs]] (imports)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.actions]] (method: defines_method) — *Returns a reference to the actions collection.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.add_action]] (method: defines_method) — *Registers a new action or submenu tree.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.build_menu_json]] (method: defines_method)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.close]] (method: defines_method) — *Gracefully closes the tele-remote client connection.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.configure_from_app_config]] (method: defines_method) — *a live-configuration callback to refresh policy dynamically at runtime.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.from_config]] (method: defines_method) — *TLS/auth policy, and the service's own advertised host/port identity.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.generate_menu_json]] (method: defines_method) — *Returns the structured JSON representation of the action tree.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.handlers]] (method: defines_method) — *Returns a reference to the registered command handlers map.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.hydrate_local_endpoint_from_config]] (method: defines_method)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.local_identity]] (method: defines_method)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.new]] (method: defines_method) — *Creates a new TeleClient instance.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.parse_capability_bool]] (method: defines_method)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.parse_tele_remote_capability]] (method: defines_method)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.push_menu_update]] (method: defines_method) — *Manually triggers transmission of updated menu schema to tele-remote.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.send_telemetry]] (method: defines_method) — *Streams an arbitrary text telemetry message to the Telegram bot admin chat.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_auth_token]] (method: defines_method) — *Configures the shared secret sent in outgoing `x-tele-auth` gRPC metadata.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_local_endpoint]] (method: defines_method) — *Configures the local host and port advertised in Tele-Remote registration messages.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_local_tls]] (method: defines_method) — *Configures service-private X.509 TLS/mTLS file paths from the `local:` section.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_priority]] (method: defines_method) — *Configures the OpenMFE menu priority for this component.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_tls_policy]] (method: defines_method) — *Configures local/remote-aware TLS enforcement.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.start]] (method: defines_method) — *Spawns the background connection manager and command dispatcher.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.update_actions]] (method: defines_method) — *Replaces all current actions and handlers.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClientPolicy.default]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.push]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|Logger]] (trait: calls) — *the real Rust caller file and line even through `Arc<dyn Logger>` dynamic dispatch.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.error]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.info]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logon]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logout]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.warning]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.new]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|ensure_safe_logger]] (function: calls) — *Ensures a valid logger is returned, falling back to a shared zero-alloc `NoOpLogger` singleton.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|logger.rs]] (imports)
- [[microservice-toolbox/rust/src/utils/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|record_event]] (function: calls)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|record_event_with_conn_delta]] (function: calls)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_auth_token]] (function: calls)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.actions]] (method: belongs_to) — *Returns a reference to the actions collection.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.add_action]] (method: belongs_to) — *Registers a new action or submenu tree.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.build_menu_json]] (method: belongs_to)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.close]] (method: belongs_to) — *Gracefully closes the tele-remote client connection.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.configure_from_app_config]] (method: belongs_to) — *a live-configuration callback to refresh policy dynamically at runtime.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.from_config]] (method: belongs_to) — *TLS/auth policy, and the service's own advertised host/port identity.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.generate_menu_json]] (method: belongs_to) — *Returns the structured JSON representation of the action tree.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.handlers]] (method: belongs_to) — *Returns a reference to the registered command handlers map.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.hydrate_local_endpoint_from_config]] (method: belongs_to)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.local_identity]] (method: belongs_to)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.new]] (method: belongs_to) — *Creates a new TeleClient instance.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.parse_capability_bool]] (method: belongs_to)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.parse_tele_remote_capability]] (method: belongs_to)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.push_menu_update]] (method: belongs_to) — *Manually triggers transmission of updated menu schema to tele-remote.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.send_telemetry]] (method: belongs_to) — *Streams an arbitrary text telemetry message to the Telegram bot admin chat.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_auth_token]] (method: belongs_to) — *Configures the shared secret sent in outgoing `x-tele-auth` gRPC metadata.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_local_endpoint]] (method: belongs_to) — *Configures the local host and port advertised in Tele-Remote registration messages.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_local_tls]] (method: belongs_to) — *Configures service-private X.509 TLS/mTLS file paths from the `local:` section.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_priority]] (method: belongs_to) — *Configures the OpenMFE menu priority for this component.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.set_tls_policy]] (method: belongs_to) — *Configures local/remote-aware TLS enforcement.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.start]] (method: belongs_to) — *Spawns the background connection manager and command dispatcher.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient.update_actions]] (method: belongs_to) — *Replaces all current actions and handlers.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClientPolicy.default]] (method: belongs_to)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClientPolicy]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClientPolicy]] (struct: defines_method)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient]] (struct: belongs_to) — *TeleClient maintains a resilient gRPC connection to tele-remote.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|TeleClient]] (struct: defines_method) — *TeleClient maintains a resilient gRPC connection to tele-remote.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
