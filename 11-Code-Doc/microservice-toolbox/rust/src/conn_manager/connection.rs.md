---
microservice: 08-Squad-Agent
type: note
status: active
tags:
- '#service/08-Squad-Agent'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/conn_manager/connection.rs`.

> **Essential Process**:
> Represents a resilient, auto-reconnecting SafeSocket-backed network connection with exponential backoff, partial-write non-replay guards, full-duplex I/O, and WireTap per-connection SAFESOCKET telemetry.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|Endpoint.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.close]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.current_endpoint]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.dial_once]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.emit_connect_telemetry]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.emit_disconnect_telemetry]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.emit_io_telemetry]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.endpoint]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.ensure_connected]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.get_endpoint]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.invalidate_conn]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.is_connected]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.load_conn]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.log_reconnect_failure]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.new_with_endpoint]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.receive]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.reconnect]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.reconnect_with_limit]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.set_stream]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.set_transport]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.swap_endpoint]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.sync_app_config]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.trigger_background_reconnect]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.update_endpoint]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.wiretap_target]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.write]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.close_conn]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.read_frame]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.transport_kind]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.write_frame]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.close_conn]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.read_frame]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.transport_kind]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.write_frame]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.effective_reconnect_mode]] (method: calls) — *otherwise Background for max_retries == -1 and Blocking for finite max_retries >= 0.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.establish_connection_endpoint]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.get_next_delay]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager]] (struct: calls) — *NetworkManager handles reliable connection establishment with retries.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (same_package)
- [[microservice-toolbox/rust/src/conn_manager/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|FreeGuard<'_>.drop]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.send_with_outcome]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle]] (struct: calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|safesock_ffi.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|safesock_ffi.rs]] (same_package)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|record_event_with_conn_delta]] (function: calls)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|Endpoint.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|Endpoint]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|Endpoint]] (struct: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.close]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.current_endpoint]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.dial_once]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.emit_connect_telemetry]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.emit_disconnect_telemetry]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.emit_io_telemetry]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.endpoint]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.ensure_connected]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.get_endpoint]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.invalidate_conn]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.is_connected]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.load_conn]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.log_reconnect_failure]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.new_with_endpoint]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.receive]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.reconnect]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.reconnect_with_limit]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.set_stream]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.set_transport]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.swap_endpoint]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.sync_app_config]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.trigger_background_reconnect]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.update_endpoint]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.wiretap_target]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.write]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection]] (struct: belongs_to) — *automated recovery, full-duplex read/write separation, and WireTap telemetry.*
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection]] (struct: defines_method) — *automated recovery, full-duplex read/write separation, and WireTap telemetry.*
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.close_conn]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.read_frame]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.transport_kind]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn.write_frame]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|RawTcpTransportConn]] (struct: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.close_conn]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.read_frame]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.transport_kind]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn.write_frame]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|SafeSocketTransportConn]] (struct: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|TransportConn]] (trait: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|TransportWriteError]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (calls)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (same_package)
- [[microservice-toolbox/rust/src/conn_manager/mod.rs.md|mod.rs]] (imports)
<!-- SYNC:END -->
