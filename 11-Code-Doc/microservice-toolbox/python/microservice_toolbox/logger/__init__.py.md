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
Automatically generated mirror for `microservice-toolbox/python/microservice_toolbox/logger/__init__.py`.

> **Essential Process**:
> Unified logging package exporting the canonical 11-level non-owning Logger Protocol, NoOpLogger singleton, ensure_safe_logger, LogLevel enum, and SSoT UniLog re-export. Failure Policy: Fail-fast when instantiating UniLog without universal-logger/libunilog.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/logger/facade.py.md|facade.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/logger.py.md|logger.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/models.py.md|models.py]] (imports)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/python/microservice_toolbox/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/config/args.py.md|args.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/config/loader.py.md|loader.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/manager.py.md|manager.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/lifecycle/manager.py.md|manager.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/__init__.py.md|__getattr__]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/messaging/connector.py.md|connector.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/network/grpc_server.py.md|grpc_server.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/notification/client.py.md|client.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|client.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/utils/init.py.md|init.py]] (imports)
<!-- SYNC:END -->
