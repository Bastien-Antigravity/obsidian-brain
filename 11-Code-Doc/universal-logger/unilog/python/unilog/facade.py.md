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
Automatically generated mirror for `universal-logger/unilog/python/unilog/facade.py`.

> **Essential Process**:
> Primary Python facade for the universal-logger library, providing synchronous and asynchronous logging methods, caller stack inspection, explicit error-checked config/flush calls, and CGO bridge interop.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_Get]] (function: calls) — *export UniLog_Config_Get*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_SetEx]] (function: calls) — *export UniLog_Config_SetEx*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_OnConfigUpdate]] (function: calls) — *export UniLog_OnConfigUpdate*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Close]] (function: calls) — *export UniLog_Close*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_FreeString]] (function: calls) — *export UniLog_FreeString*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Init]] (function: calls) — *export UniLog_Init*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_AddMetadata]] (function: calls) — *export UniLog_AddMetadata*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_FlushEx]] (function: calls) — *export UniLog_FlushEx*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_GetLevel]] (function: calls) — *export UniLog_GetLevel*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_LogWithMetadata]] (function: calls) — *export UniLog_LogWithMetadata*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_SetLevel]] (function: calls) — *export UniLog_SetLevel*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_SetMetadata]] (function: calls) — *export UniLog_SetMetadata*
- [[universal-logger/src/cgo_bridge/notif_callback.go.md|UniLog_RegisterNotifCallback]] (function: calls) — *export UniLog_RegisterNotifCallback*
- [[universal-logger/unilog/python/unilog/listeners.py.md|ConfigUpdateListener]] (class: calls)
- [[universal-logger/unilog/python/unilog/listeners.py.md|_put]] (function: calls) — *Internal thread-safe bridge to push data from Go into the Python event loop*
- [[universal-logger/unilog/python/unilog/listeners.py.md|listeners.py]] (imports)
- [[universal-logger/unilog/python/unilog/listeners.py.md|listeners.py]] (same_package)
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel]] (struct: calls)

### 🔌 Consumers (Inbound)
- [[universal-logger/unilog/python/unilog/facade.py.md|UniLog]] (class: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|__aenter__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|__aexit__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|__del__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|__enter__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|__exit__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|__init__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|_async_log]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|_bridge_cb]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|_dispatch_log_to_cgo]] (function: belongs_to) — *Primary bridge to the Go shared library for all logging events*
- [[universal-logger/unilog/python/unilog/facade.py.md|_dispatch_update]] (function: belongs_to) — *Internal bridge called from Go shared library background thread.*
- [[universal-logger/unilog/python/unilog/facade.py.md|_get_caller_info]] (function: belongs_to) — *Capture caller metadata from the current stack trace*
- [[universal-logger/unilog/python/unilog/facade.py.md|_log]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|add_metadata]] (function: belongs_to) — *Add a single key-value pair to all future logs.*
- [[universal-logger/unilog/python/unilog/facade.py.md|async_critical]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_debug]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_error]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_info]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_logon]] (function: belongs_to) — *Async Specialized Domain Methods*
- [[universal-logger/unilog/python/unilog/facade.py.md|async_logout]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_report]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_schedule]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_stream]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_trade]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|async_warning]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|close]] (function: belongs_to) — *Manually release the logger session, draining Go callbacks before releasing Python closures.*
- [[universal-logger/unilog/python/unilog/facade.py.md|critical]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|debug]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|error]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|flush]] (function: belongs_to) — *Flush buffered log entries to underlying sinks and raise on error.*
- [[universal-logger/unilog/python/unilog/facade.py.md|get_config]] (function: belongs_to) — *Retrieve a configuration value from the distributed config service (Zero-Leak FFI).*
- [[universal-logger/unilog/python/unilog/facade.py.md|get_level]] (function: belongs_to) — *Retrieve the current log level from the Go core.*
- [[universal-logger/unilog/python/unilog/facade.py.md|info]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|logon]] (function: belongs_to) — *Specialized Domain Methods*
- [[universal-logger/unilog/python/unilog/facade.py.md|logout]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|on_config_update]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|on_notification]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|report]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|schedule]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|set_config]] (function: belongs_to) — *Update a configuration value and raise RuntimeError if the Go core reports a failure.*
- [[universal-logger/unilog/python/unilog/facade.py.md|set_level]] (function: belongs_to) — *Change the current log level dynamically.*
- [[universal-logger/unilog/python/unilog/facade.py.md|set_metadata]] (function: belongs_to) — *Replace all existing metadata with the provided dictionary.*
- [[universal-logger/unilog/python/unilog/facade.py.md|stream]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|trade]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/facade.py.md|warning]] (function: belongs_to)
<!-- SYNC:END -->
