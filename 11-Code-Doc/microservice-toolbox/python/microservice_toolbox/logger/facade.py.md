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
Automatically generated mirror for `microservice-toolbox/python/microservice_toolbox/logger/facade.py`.

> **Essential Process**:
> Single-Source-of-Truth re-export bridge delegating Python UniLog and ConfigUpdateListener directly to the authoritative `unilog` package from `universal-logger` with zero wrapper frames so `sys._getframe(3)` captures the exact Python caller file, line, function, and module. Failure Policy: Fail-fast RuntimeError upon instantiation when `unilog` / `libunilog` is absent.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/python/microservice_toolbox/logger/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/facade.py.md|ConfigUpdateListener]] (class: belongs_to) — *Fail-fast stub exposed only when the authoritative unilog package is unavailable.*
- [[microservice-toolbox/python/microservice_toolbox/logger/facade.py.md|UniLog]] (class: belongs_to) — *Fail-fast stub exposed only when the authoritative unilog package is unavailable.*
- [[microservice-toolbox/python/microservice_toolbox/logger/facade.py.md|_UNILOG_IMPORT_ERROR_MSG]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/logger/facade.py.md|__init__]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/utils/init.py.md|init.py]] (calls)
<!-- SYNC:END -->
