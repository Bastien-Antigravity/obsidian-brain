---
source: safe-socket/safesock/python/safesocket/bridge.py
workspace: safe-socket
type: code-mirror
status: auto-generated
<<<<<<< HEAD
last_sync: 2026-12-02T18:15:10.571666
=======
last_sync: 2026-11-29T15:48:57.463615
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
---

# Mirror: bridge.py

## 📝 Description
Automatically generated mirror for `safe-socket/safesock/python/safesocket/bridge.py`.

> **Essential Process**:
> Loads the libsafesocket shared library (.dylib, .so, .dll), binds C ABI function signatures via ctypes, and provides thread-local error extraction helpers.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/cmd/libsafesocket/main.go.md|SafeSocket_GetSocketError]] (function: calls) — *export SafeSocket_GetSocketError*

### 🔌 Consumers (Inbound)
- [[safe-socket/safesock/python/safesocket/bridge.py.md|get_last_error]] (function: belongs_to) — *Retrieves the thread-local error message from libsafesocket.*
- [[safe-socket/safesock/python/safesocket/connection.py.md|connection.py]] (calls)
- [[safe-socket/safesock/python/safesocket/connection.py.md|connection.py]] (imports)
- [[safe-socket/safesock/python/safesocket/connection.py.md|connection.py]] (same_package)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|safesocket.py]] (calls)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|safesocket.py]] (imports)
- [[safe-socket/safesock/python/safesocket/safesocket.py.md|safesocket.py]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
