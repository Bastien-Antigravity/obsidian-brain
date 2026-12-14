---
source: microservice-toolbox/rust/src/notification/client.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-10-11 22:43:29.197102
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: client.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/notification/client.rs`.

> **Essential Process**:
> High-level client facade enabling L2 and L3 Rust microservices to send direct, multi-channel notifications to notif-server via the libnotif CGO FFI bridge.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/rust/src/config/ffi.rs.md|ffi.rs]] (imports)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_grpc_listen_addr]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig]] (struct: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|LocalTLSConfig.is_empty]] (method: calls) — *Semantic helper to match Go LoadConfigWithLogger().*
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (imports)
- [[microservice-toolbox/rust/src/config/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.close]] (method: defines_method)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.from_config]] (method: defines_method) — *capability address from the provided ecosystem AppConfig.*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send]] (method: defines_method) — *1-line helper dispatching an untyped or informational notification*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_alert]] (method: defines_method) — *Dispatches a categorized notification with a specific severity level*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_alert_sync]] (method: defines_method)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_sync]] (method: defines_method)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_with_attachment]] (method: defines_method) — *Dispatches a full notification payload including level, message,*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_with_attachment_sync]] (method: defines_method)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.set_timeout]] (method: defines_method)
- [[microservice-toolbox/rust/src/notification/ffi.rs.md|ffi.rs]] (same_package)
- [[microservice-toolbox/rust/src/notification/ffi.rs.md|get_lib]] (function: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|DefaultLogger.debug]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|DefaultLogger.info]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|DefaultLogger.warning]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|Logger]] (trait: calls) — *Logger trait defines the standard interface for structured logging across the toolbox.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|ensure_safe_logger]] (function: calls) — *In strict mode (STRICT_LOGGER=true), panics to prevent microservices from running dark.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|logger.rs]] (imports)
- [[microservice-toolbox/rust/src/utils/mod.rs.md|mod.rs]] (imports)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/notification/client.rs.md|DEFAULT_TIMEOUT]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.close]] (method: belongs_to)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.from_config]] (method: belongs_to) — *capability address from the provided ecosystem AppConfig.*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send]] (method: belongs_to) — *1-line helper dispatching an untyped or informational notification*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_alert]] (method: belongs_to) — *Dispatches a categorized notification with a specific severity level*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_alert_sync]] (method: belongs_to)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_sync]] (method: belongs_to)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_with_attachment]] (method: belongs_to) — *Dispatches a full notification payload including level, message,*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.send_with_attachment_sync]] (method: belongs_to)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient.set_timeout]] (method: belongs_to)
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient]] (struct: belongs_to) — *notifications directly from Rust microservices to notif-server via libnotif.*
- [[microservice-toolbox/rust/src/notification/client.rs.md|NotificationClient]] (struct: defines_method) — *notifications directly from Rust microservices to notif-server via libnotif.*
- [[microservice-toolbox/rust/src/notification/ffi.rs.md|ffi.rs]] (calls)
- [[microservice-toolbox/rust/src/notification/ffi.rs.md|ffi.rs]] (same_package)
- [[microservice-toolbox/rust/src/notification/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/teleremote/mod.rs.md|mod.rs]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
