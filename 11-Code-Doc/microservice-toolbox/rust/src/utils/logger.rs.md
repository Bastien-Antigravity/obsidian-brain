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
Automatically generated mirror for `microservice-toolbox/rust/src/utils/logger.rs`.

> **Essential Process**:
> Standardized 11-level non-owning logging abstraction for Rust microservices with automatic #[track_caller] source-location propagation across Arc<dyn Logger>. Failure Policy: Returns shared zero-alloc NoOpLogger singleton when None is supplied.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/logger/facade.py.md|UniLog]] (class: calls) — *Fail-fast stub exposed only when the authoritative unilog package is unavailable.*
- [[microservice-toolbox/python/microservice_toolbox/logger/models.py.md|LogLevel]] (class: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.critical]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.debug]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.error]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.info]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.logon]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.logout]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.push]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.report]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.schedule]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.stream]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.trade]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.warning]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.critical]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.debug]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.error]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.info]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logon]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logout]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.report]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.schedule]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.stream]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.trade]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.warning]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.critical]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.debug]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.error]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.info]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.inner]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.log_at]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.logon]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.logout]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.report]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.schedule]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.stream]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.trade]] (method: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/notification/NotificationClient.hpp.md|NotificationClient.hpp]] (calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (imports)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (calls)
- [[microservice-toolbox/rust/src/conn_manager/manager.rs.md|manager.rs]] (imports)
- [[microservice-toolbox/rust/src/lib.rs.md|lib.rs]] (imports)
- [[microservice-toolbox/rust/src/lifecycle/manager.rs.md|manager.rs]] (calls)
- [[microservice-toolbox/rust/src/lifecycle/manager.rs.md|manager.rs]] (imports)
- [[microservice-toolbox/rust/src/messaging/connector.rs.md|connector.rs]] (calls)
- [[microservice-toolbox/rust/src/messaging/connector.rs.md|connector.rs]] (imports)
- [[microservice-toolbox/rust/src/notification/client.rs.md|client.rs]] (calls)
- [[microservice-toolbox/rust/src/notification/client.rs.md|client.rs]] (imports)
- [[microservice-toolbox/rust/src/spec.rs.md|spec.rs]] (calls)
- [[microservice-toolbox/rust/src/spec.rs.md|spec.rs]] (imports)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (calls)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (imports)
- [[microservice-toolbox/rust/src/trace.rs.md|trace.rs]] (calls)
- [[microservice-toolbox/rust/src/trace.rs.md|trace.rs]] (imports)
- [[microservice-toolbox/rust/src/utils/helpers.rs.md|helpers.rs]] (calls)
- [[microservice-toolbox/rust/src/utils/helpers.rs.md|helpers.rs]] (same_package)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.critical]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.debug]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.error]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.info]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.logon]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.logout]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.push]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.report]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.schedule]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.stream]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.trade]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.warning]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger]] (struct: defines_method)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|Logger]] (trait: belongs_to) — *the real Rust caller file and line even through `Arc<dyn Logger>` dynamic dispatch.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.critical]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.debug]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.error]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.info]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logon]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logout]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.report]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.schedule]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.stream]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.trade]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.warning]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger]] (struct: belongs_to) — *Zero-allocation silent fallback logger used when no concrete logger is injected.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger]] (struct: defines_method) — *Zero-allocation silent fallback logger used when no concrete logger is injected.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.critical]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.debug]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.error]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.info]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.inner]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.log_at]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.logon]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.logout]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.report]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.schedule]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.stream]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.trade]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.warning]] (method: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger]] (struct: belongs_to) — *file, line, and derived module metadata across `Arc<dyn Logger>` dynamic dispatch.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger]] (struct: defines_method) — *file, line, and derived module metadata across `Arc<dyn Logger>` dynamic dispatch.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|derive_rust_module_from_file]] (function: belongs_to) — *Derives a clean Rust module path from a source file path reported by `Location::caller().file()`.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|ensure_safe_logger]] (function: belongs_to) — *Ensures a valid logger is returned, falling back to a shared zero-alloc `NoOpLogger` singleton.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|test_derive_rust_module_from_file]] (function: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|test_ensure_safe_logger_noop_singleton]] (function: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|test_ensure_safe_logger_passthrough]] (function: belongs_to)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|test_track_caller_propagates_through_dyn_logger]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|mod.rs]] (calls)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|mod.rs]] (imports)
<!-- SYNC:END -->
