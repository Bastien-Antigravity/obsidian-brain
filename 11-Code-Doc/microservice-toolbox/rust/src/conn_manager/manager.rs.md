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
Automatically generated mirror for `microservice-toolbox/rust/src/conn_manager/manager.rs`.

> **Essential Process**:
> Manages polyglot inter-service network connections backed by SafeSocket (with X.509 TLS/mTLS parity via AppConfig), exponential backoff, and custom dialers.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/go/pkg/conn_manager/manager.go.md|OnErrorHandler]] (struct: calls) — *msg: a descriptive message providing additional context.*
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|with_reconnect_mode]] (function: calls) — *Explicitly sets operational write/receive recovery mode (BACKGROUND or BLOCKING).*
- [[microservice-toolbox/python/microservice_toolbox/logger/models.py.md|from_str]] (function: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.from_value]] (method: calls) — *Creates an AppConfig wrapping explicit yaml value data.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_value]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|Endpoint]] (struct: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.current_endpoint]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.get_endpoint]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.new_with_endpoint]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.reconnect]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.reconnect_with_limit]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.set_transport]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection.write]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|ManagedConnection]] (struct: calls) — *automated recovery, full-duplex read/write separation, and WireTap telemetry.*
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|TransportConn]] (trait: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|TransportWriteError]] (struct: calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|connection.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|connection.rs]] (same_package)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn.close_conn]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn.read_frame]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn.transport_kind]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn.write_frame]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect_blocking]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect_capability]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect_non_blocking]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect_with_retry]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.effective_reconnect_mode]] (method: defines_method) — *otherwise Background for max_retries == -1 and Blocking for finite max_retries >= 0.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.establish_connection]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.establish_connection_endpoint]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.establish_connection_raw]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.get_next_delay]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_critical]] (method: defines_method) — *Infinite retries, aggressive backoff.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_performance]] (method: defines_method) — *Short timeouts, low delay, background reconnection.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_standard]] (method: defines_method) — *Limited retries, moderate backoff.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_with_all]] (method: defines_method) — *We intentionally allow this to maintain 1:1 API parity with Go and Python.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_with_config]] (method: defines_method) — *Defaults to infinite retries (-1) for 1:1 parity with Go NewNetworkManager & Python.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.with_dialer]] (method: defines_method) — *Installs a custom transport dialer (e.g. for deterministic tests).*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.with_raw_tcp]] (method: defines_method) — *Opts into raw unframed TCP mode explicitly (default transport is authoritative SafeSocket).*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.with_reconnect_mode]] (method: defines_method) — *Explicitly selects ReconnectMode::Background or ReconnectMode::Blocking for operational I/O recovery.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn.close_conn]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn.read_frame]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn.transport_kind]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn.write_frame]] (method: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.close]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketClientHandle.receive]] (method: calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|SafeSocketDialConfig]] (struct: calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|safesock_ffi.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|safesock_ffi.rs]] (same_package)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|Logger]] (trait: calls) — *the real Rust caller file and line even through `Arc<dyn Logger>` dynamic dispatch.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.debug]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.error]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logon]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.warning]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|ensure_safe_logger]] (function: calls) — *Ensures a valid logger is returned, falling back to a shared zero-alloc `NoOpLogger` singleton.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|logger.rs]] (imports)
- [[microservice-toolbox/rust/src/utils/mod.rs.md|mod.rs]] (imports)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|connection.rs]] (calls)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|connection.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/connection.rs.md|connection.rs]] (same_package)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|ConnectionMode]] (enum: belongs_to) — *ConnectionMode defines how the manager handles the initial connection.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn.close_conn]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn.read_frame]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn.transport_kind]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn.write_frame]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|DuplexMockConn]] (struct: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect_blocking]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect_capability]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect_non_blocking]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.connect_with_retry]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.effective_reconnect_mode]] (method: belongs_to) — *otherwise Background for max_retries == -1 and Blocking for finite max_retries >= 0.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.establish_connection]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.establish_connection_endpoint]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.establish_connection_raw]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.get_next_delay]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_critical]] (method: belongs_to) — *Infinite retries, aggressive backoff.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_performance]] (method: belongs_to) — *Short timeouts, low delay, background reconnection.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_standard]] (method: belongs_to) — *Limited retries, moderate backoff.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_with_all]] (method: belongs_to) — *We intentionally allow this to maintain 1:1 API parity with Go and Python.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.new_with_config]] (method: belongs_to) — *Defaults to infinite retries (-1) for 1:1 parity with Go NewNetworkManager & Python.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.with_dialer]] (method: belongs_to) — *Installs a custom transport dialer (e.g. for deterministic tests).*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.with_raw_tcp]] (method: belongs_to) — *Opts into raw unframed TCP mode explicitly (default transport is authoritative SafeSocket).*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager.with_reconnect_mode]] (method: belongs_to) — *Explicitly selects ReconnectMode::Background or ReconnectMode::Blocking for operational I/O recovery.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager]] (struct: belongs_to) — *NetworkManager handles reliable connection establishment with retries.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|NetworkManager]] (struct: defines_method) — *NetworkManager handles reliable connection establishment with retries.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|OptionalHandler]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn.close_conn]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn.read_frame]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn.transport_kind]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn.write_frame]] (method: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|PartialWriteMockConn]] (struct: defines_method)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|ReconnectMode]] (enum: belongs_to) — *ReconnectMode defines how operational I/O (write/receive) recovers when disconnected.*
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|new_network_manager]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|new_network_manager_with_all]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_concurrent_receive_write_and_close_interrupts_blocked_receive]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_connect_capability_resolution]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_connect_non_blocking_returns_immediately]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_managed_connection_reconnect_max_retries]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_on_error_unified_hook]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_partial_write_does_not_replay_corrupted_frame]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_receive_failure_invalidates_and_reconnects_without_stale_reuse]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_reconnect_mode_blocking_vs_background_and_close_cancellation]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_strategies_presets]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|test_unified_connect]] (function: belongs_to)
- [[microservice-toolbox/rust/src/conn_manager/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (calls)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (imports)
<!-- SYNC:END -->
