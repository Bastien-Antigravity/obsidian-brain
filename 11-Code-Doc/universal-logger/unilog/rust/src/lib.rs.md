---
microservice: universal-logger
type: note
status: active
tags:
- '#service/universal-logger'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `universal-logger/unilog/rust/src/lib.rs`.

> **Essential Process**:
> ! Rust wrapper crate for universal-logger, providing safe Rust abstractions, ! RAII lifecycle (Drop), handle-isolated callbacks, logging macros, metadata management, and C FFI bindings. ! ! DATA FLOW: ! 1. Input: Rust string slices (&str), LogLevel enum values, and metadata maps. ! 2. Logic: Converts Rust types to C-compatible pointers and delegates to ffi::UniLog_* C ABI. ! 3. Output: Transmits structured logs, flushed buffers, and configuration updates across the FFI frontier. ! ! KEY PARAMETERS: ! - app_name: Name identifier for the calling Rust service or client. ! - config_profile: Configuration strategy profile ('standalone', 'service'). ! - logger_profile: Log sink configuration profile ('devel', 'production'). use libc::{c_int, uintptr_t}; use std::ffi::{CStr, CString}; use std::sync::Arc; mod ffi; mod level; [macro_use] pub mod macros; pub use level::LogLevel;

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_Get]] (function: calls) — *export UniLog_Config_Get*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_SetEx]] (function: calls) — *export UniLog_Config_SetEx*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_OnConfigUpdateEx]] (function: calls) — *export UniLog_OnConfigUpdateEx*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Close]] (function: calls) — *export UniLog_Close*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_FreeString]] (function: calls) — *export UniLog_FreeString*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Init]] (function: calls) — *export UniLog_Init*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_AddMetadata]] (function: calls) — *export UniLog_AddMetadata*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_FlushEx]] (function: calls) — *export UniLog_FlushEx*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_GetLevel]] (function: calls) — *export UniLog_GetLevel*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_LogWithMetadata]] (function: calls) — *export UniLog_LogWithMetadata*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_SetLevel]] (function: calls) — *export UniLog_SetLevel*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_SetMetadata]] (function: calls) — *export UniLog_SetMetadata*
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|UniLog_RegisterNotifCallbackEx]] (function: calls) — *export UniLog_RegisterNotifCallbackEx*
- [[universal-logger/unilog/rust/src/ffi.rs.md|UNILOG_OK]] (constant: calls)
- [[universal-logger/unilog/rust/src/ffi.rs.md|ffi.rs]] (imports)
- [[universal-logger/unilog/rust/src/ffi.rs.md|ffi.rs]] (same_package)
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel.from_raw]] (method: calls) — *Converts a raw GoInt (i64) severity returned by libunilog into a canonical LogLevel.*
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel]] (struct: calls)
- [[universal-logger/unilog/rust/src/level.rs.md|level.rs]] (imports)
- [[universal-logger/unilog/rust/src/level.rs.md|level.rs]] (same_package)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.add_metadata]] (method: defines_method) — *Adds a single metadata field to all future logs.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.critical]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.debug]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.drop]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.error]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.flush]] (method: defines_method) — *Flushes buffered log entries to the underlying sink without closing the session.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.get_config]] (method: defines_method) — *Retrieves a configuration value, freeing the returned string with the library allocator.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.get_level]] (method: defines_method) — *Retrieves the current log level from the Go core.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.info]] (method: defines_method) — *Convenience logging methods with accurate caller file/line capture.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.log_with_metadata]] (method: defines_method) — *Logs a message with custom metadata.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.logon]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.logout]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.new]] (method: defines_method) — *Initializes a new logger session via the Go shared library.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.on_config_update]] (method: defines_method) — *Registers a per-session callback invoked on live configuration updates.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.on_notification]] (method: defines_method) — *Registers a per-session callback executed when a local notification is received.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.report]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.schedule]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_config]] (method: defines_method) — *Updates a configuration value in memory (infallible compatibility wrapper).*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_level]] (method: defines_method) — *Dynamically updates the log level.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_metadata]] (method: defines_method) — *Replaces all metadata with the provided JSON-serializable map.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.stream]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.trade]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.try_set_config]] (method: defines_method) — *Updates a configuration value and returns an explicit Result reflecting Go-side errors.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.add_metadata]] (method: belongs_to) — *Adds a single metadata field to all future logs.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.critical]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.debug]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.drop]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.error]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.flush]] (method: belongs_to) — *Flushes buffered log entries to the underlying sink without closing the session.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.get_config]] (method: belongs_to) — *Retrieves a configuration value, freeing the returned string with the library allocator.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.get_level]] (method: belongs_to) — *Retrieves the current log level from the Go core.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.info]] (method: belongs_to) — *Convenience logging methods with accurate caller file/line capture.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.log_with_metadata]] (method: belongs_to) — *Logs a message with custom metadata.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.logon]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.logout]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.new]] (method: belongs_to) — *Initializes a new logger session via the Go shared library.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.on_config_update]] (method: belongs_to) — *Registers a per-session callback invoked on live configuration updates.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.on_notification]] (method: belongs_to) — *Registers a per-session callback executed when a local notification is received.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.report]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.schedule]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_config]] (method: belongs_to) — *Updates a configuration value in memory (infallible compatibility wrapper).*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_level]] (method: belongs_to) — *Dynamically updates the log level.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_metadata]] (method: belongs_to) — *Replaces all metadata with the provided JSON-serializable map.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.stream]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.trade]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.try_set_config]] (method: belongs_to) — *Updates a configuration value and returns an explicit Result reflecting Go-side errors.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.warning]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog]] (struct: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog]] (struct: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|setup_isolated_test_env]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_config_operations]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_flush_and_try_set_config]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_log_level_values]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_logger_lifecycle]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_logging_macros]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_metadata_operations]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_multi_instance_isolated_callbacks_and_drop]] (function: belongs_to)
<!-- SYNC:END -->
