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
Automatically generated mirror for `microservice-toolbox/rust/src/messaging/connector.rs`.

> **Essential Process**:
> Establishes and manages resilient connections to NATS message brokers.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|Logger]] (trait: calls) — *the real Rust caller file and line even through `Arc<dyn Logger>` dynamic dispatch.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.error]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logon]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.logout]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.warning]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|UniLogger.new]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|ensure_safe_logger]] (function: calls) — *Ensures a valid logger is returned, falling back to a shared zero-alloc `NoOpLogger` singleton.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|logger.rs]] (imports)
- [[microservice-toolbox/rust/src/utils/mod.rs.md|mod.rs]] (imports)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/messaging/connector.rs.md|compute_reconnect_delay]] (function: belongs_to) — *Computes bounded exponential reconnect delay with 20% jitter for NATS broker recovery.*
- [[microservice-toolbox/rust/src/messaging/connector.rs.md|connect]] (function: belongs_to) — *Establishes an asynchronous connection to the NATS server and configures event logging.*
<!-- SYNC:END -->
