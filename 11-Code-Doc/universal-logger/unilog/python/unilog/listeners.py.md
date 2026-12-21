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
Automatically generated mirror for `universal-logger/unilog/python/unilog/listeners.py`.

> **Essential Process**:
> Asynchronous event listeners and subscription streams for configuration updates and telemetry notifications in the Python UniLog client with deterministic cleanup.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[universal-logger/unilog/python/test_unified_callback.py.md|test_unified_callback.py]] (calls)
- [[universal-logger/unilog/python/unilog/facade.py.md|facade.py]] (calls)
- [[universal-logger/unilog/python/unilog/facade.py.md|facade.py]] (imports)
- [[universal-logger/unilog/python/unilog/facade.py.md|facade.py]] (same_package)
- [[universal-logger/unilog/python/unilog/listeners.py.md|ConfigUpdateListener]] (class: belongs_to)
- [[universal-logger/unilog/python/unilog/listeners.py.md|__aenter__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/listeners.py.md|__aexit__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/listeners.py.md|__aiter__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/listeners.py.md|__anext__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/listeners.py.md|__del__]] (function: belongs_to) — *Destruction guard to prevent leaks by unhooking from parent*
- [[universal-logger/unilog/python/unilog/listeners.py.md|__init__]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/listeners.py.md|_put]] (function: belongs_to) — *Internal thread-safe bridge to push data from Go into the Python event loop*
- [[universal-logger/unilog/python/unilog/listeners.py.md|aclose]] (function: belongs_to) — *Asynchronously closes and detaches this listener.*
- [[universal-logger/unilog/python/unilog/listeners.py.md|close]] (function: belongs_to) — *Detaches this listener from its parent facade immediately.*
<!-- SYNC:END -->
