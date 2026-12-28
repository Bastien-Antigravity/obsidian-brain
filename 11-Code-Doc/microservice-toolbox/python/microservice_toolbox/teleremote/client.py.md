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
Automatically generated mirror for `microservice-toolbox/python/microservice_toolbox/teleremote/client.py`.

> **Essential Process**:
> Provides a resilient, bi-directional gRPC Tele-Remote client matching the Go package design. Maintains a resilient stream connection to the tele-remote service, manages action registration, serializes menu configuration (including OpenMFE priority & ordering) to JSON, enforces TLS/mTLS and x-tele-auth policies, and dispatches callbacks.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|write]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|get_next_delay]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|manager.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|new_critical_strategy]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/logger/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/logger.py.md|ensure_safe_logger]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/utils/helpers.py.md|get_hostname]] (function: calls) — *Get OS system hostname (cached); returns empty string on error (zero silent fallback).*
- [[microservice-toolbox/python/microservice_toolbox/utils/helpers.py.md|helpers.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|is_enabled]] (function: calls) — *Returns whether real-time connection tracking is active.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|record_event]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|set_auth_token]] (function: calls) — *Sets the optional M2M Bearer token sent to the WireTap ingestion hub.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|wiretap.py]] (imports)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|Action]] (class: belongs_to) — *Action defines a single interactive element in the Telegram UI.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|TeleClient]] (class: belongs_to) — *TeleClient maintains a resilient gRPC connection to tele-remote.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|__init__]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_apply_app_config_policy]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_command_dispatcher]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_connection_manager]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_convert_action_to_btn]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_count_leaf_labels]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_disconnect]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_hydrate_local_endpoint_from_config]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_join_action_path]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_log_transient_reconnect_warning]] (function: belongs_to) — *Rate-limits repeated transient reconnect warnings (1st attempt, every 10th, or >=60s).*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_on_live_update]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_parse_capability_bool]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_rebuild_handlers]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_register_handlers_recursive]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_run_handler]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|_send_registration]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|add_action]] (function: belongs_to) — *Registers a new action or sub-menu tree.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|close]] (function: belongs_to) — *Gracefully stops the client.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|configure_from_app_config]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|from_config]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|generate_menu_json]] (function: belongs_to) — *Returns the structured JSON representation of the action tree.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|push_menu_update]] (function: belongs_to) — *Pushes the updated dynamic menu JSON over the active gRPC stream when connected.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|send_telemetry]] (function: belongs_to) — *Streams an arbitrary text message to the Telegram admin chat.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_auth_token]] (function: belongs_to) — *Configures the shared secret sent in outgoing x-tele-auth gRPC metadata.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_local_endpoint]] (function: belongs_to) — *Configures the local service host/port reported in Tele-Remote registration payloads.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_local_tls]] (function: belongs_to) — *Configures service-private X.509 TLS/mTLS file paths from the local: section.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_on_power_off]] (function: belongs_to) — *Registers a callback invoked when tele-remote broadcasts an emergency POWER_OFF command.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_priority]] (function: belongs_to) — *Configures the OpenMFE menu priority for this component.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_ssl_credentials]] (function: belongs_to) — *Configures explicit gRPC ChannelCredentials for the connection.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|set_tls_policy]] (function: belongs_to) — *Configures local/remote-aware TLS enforcement.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|start]] (function: belongs_to) — *Initiates the connection and registration process.*
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|update_actions]] (function: belongs_to) — *Replaces all current actions and handlers.*
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (calls)
<!-- SYNC:END -->
