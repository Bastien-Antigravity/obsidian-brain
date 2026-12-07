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
> ! Rust wrapper crate for universal-logger, providing safe Rust abstractions, ! RAII lifecycle (Drop), logging macros, metadata management, and C FFI bindings. ! ! DATA FLOW: ! 1. Input: Rust string slices (&str), LogLevel enum values, and metadata maps. ! 2. Logic: Converts Rust types to C-compatible pointers and delegates to ffi::UniLog_* C ABI. ! 3. Output: Transmits structured logs and configuration updates across the FFI frontier. ! ! KEY PARAMETERS: ! - app_name: Name identifier for the calling Rust service or client. ! - config_profile: Configuration strategy profile ('standalone', 'service'). ! - logger_profile: Log sink configuration profile ('devel', 'production'). use libc::{c_int, free, uintptr_t}; use std::ffi::{CStr, CString}; use std::sync::Arc; mod ffi; mod level; [macro_use] pub mod macros; pub use level::LogLevel;

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_Get]] (function: calls) — *export UniLog_Config_Get_Safe*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_Set]] (function: calls) — *export UniLog_Config_Set*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_OnConfigUpdate]] (function: calls) — *export UniLog_OnConfigUpdate*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Close]] (function: calls) — *export UniLog_Close*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Init]] (function: calls) — *export UniLog_Init*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_AddMetadata]] (function: calls) — *export UniLog_AddMetadata*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_GetLevel]] (function: calls) — *export UniLog_GetLevel*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_LogWithMetadata]] (function: calls) — *export UniLog_LogWithMetadata*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_SetLevel]] (function: calls) — *export UniLog_SetLevel*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_SetMetadata]] (function: calls) — *export UniLog_SetMetadata*
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|UniLog_RegisterNotifCallback]] (function: calls) — *export UniLog_RegisterNotifCallback*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.add_metadata]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.critical]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.debug]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.drop]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.error]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.get_config]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.get_level]] (method: defines_method) — *Adds a single metadata field to all future logs.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.info]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.log_with_metadata]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.logon]] (method: defines_method) — *Retrieves a configuration value.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.logout]] (method: defines_method) — *Safety: UniLog_Config_Get returns a C-allocated string freed immediately below.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.new]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.on_config_update]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.on_notification]] (method: defines_method) — *Dynamically updates the log level.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.report]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.schedule]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_config]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_level]] (method: defines_method) — *Safety: handle is valid for &self.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_metadata]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.stream]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.trade]] (method: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[universal-logger/unilog/rust/build.rs.md|build.rs]] (calls)
- [[universal-logger/unilog/rust/src/lib.rs.md|LogLevel]] (enum: belongs_to) — *Dynamically updates the log level.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.add_metadata]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.critical]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.debug]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.drop]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.error]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.get_config]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.get_level]] (method: belongs_to) — *Adds a single metadata field to all future logs.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.info]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.log_with_metadata]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.logon]] (method: belongs_to) — *Retrieves a configuration value.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.logout]] (method: belongs_to) — *Safety: UniLog_Config_Get returns a C-allocated string freed immediately below.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.new]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.on_config_update]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.on_notification]] (method: belongs_to) — *Dynamically updates the log level.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.report]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.schedule]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_config]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_level]] (method: belongs_to) — *Safety: handle is valid for &self.*
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.set_metadata]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.stream]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.trade]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog.warning]] (method: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog]] (struct: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|UniLog]] (struct: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|c_callback_bridge]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|c_notif_callback_bridge]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|setup_isolated_test_env]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_config_operations]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_log_level_values]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_logger_lifecycle]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_logging_macros]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|test_metadata_operations]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_critical]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_debug]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_error]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_info]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_logon]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_logout]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_report]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_schedule]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_stream]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_trade]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|unilog_warning]] (macro: belongs_to)
- [[universal-logger/unilog/rust/src/main.rs.md|main.rs]] (calls)
- [[universal-logger/unilog/rust/src/main.rs.md|main.rs]] (same_package)
<!-- SYNC:END -->
