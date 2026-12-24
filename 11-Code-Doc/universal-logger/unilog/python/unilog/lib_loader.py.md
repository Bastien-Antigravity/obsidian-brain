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
Automatically generated mirror for `universal-logger/unilog/python/unilog/lib_loader.py`.

> **Essential Process**:
> Dynamic library loader for libunilog, locating and binding ctypes FFI function signatures across Linux (.so), macOS (.dylib), and Windows (.dll).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[universal-logger/unilog/python/test_unilog.py.md|test_unilog.py]] (calls)
- [[universal-logger/unilog/python/test_unilog.py.md|test_unilog.py]] (imports)
- [[universal-logger/unilog/python/unilog/lib_loader.py.md|CALLBACK_EX_TYPE]] (constant: belongs_to)
- [[universal-logger/unilog/python/unilog/lib_loader.py.md|CALLBACK_TYPE]] (constant: belongs_to) — *Shared Bridge Callbacks matching libunilog.h typedefs*
- [[universal-logger/unilog/python/unilog/lib_loader.py.md|EXPECTED_UNILOG_ABI_VERSION]] (constant: belongs_to)
- [[universal-logger/unilog/python/unilog/lib_loader.py.md|LAST_LOAD_ERROR]] (constant: belongs_to)
- [[universal-logger/unilog/python/unilog/lib_loader.py.md|_load_lib]] (function: belongs_to)
- [[universal-logger/unilog/python/unilog/lib_loader.py.md|_verify_candidate_abi]] (function: belongs_to) — *Verifies that the loaded libunilog shared object matches EXPECTED_UNILOG_ABI_VERSION.*
<!-- SYNC:END -->
