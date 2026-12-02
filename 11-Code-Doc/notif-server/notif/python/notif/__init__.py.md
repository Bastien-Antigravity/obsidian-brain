---
source: notif-server/notif/python/notif/__init__.py
workspace: notif-server
type: code-mirror
status: auto-generated
last_sync: 2026-10-11 22:43:29.324057
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: __init__.py

## 📝 Description
Automatically generated mirror for `notif-server/notif/python/notif/__init__.py`.

> **Essential Process**:
> Standalone Python client wrapper for notif-server via the libnotif CGO shared library bridge. Failure Policy: Fail-Fast on missing target_addr or unresolvable libnotif binary; raise NotifError with FFI diagnostic string on non-zero C ABI return codes.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/cmd/libnotif/main.go.md|Notif_FreeString]] (function: calls) — *export Notif_FreeString*
- [[notif-server/cmd/libnotif/main.go.md|Notif_GetLastError]] (function: calls) — *export Notif_GetLastError*
- [[notif-server/cmd/libnotif/main.go.md|Notif_SendWithTimeout]] (function: calls) — *export Notif_SendWithTimeout*
- [[notif-server/notif/python/notif/exceptions.py.md|NotifError]] (class: calls) — *Exception raised when notification dispatch fails.*
- [[notif-server/notif/python/notif/exceptions.py.md|exceptions.py]] (imports)
- [[notif-server/notif/python/notif/exceptions.py.md|exceptions.py]] (same_package)

### 🔌 Consumers (Inbound)
- [[notif-server/notif/python/notif/__init__.py.md|NotifClient]] (class: belongs_to)
- [[notif-server/notif/python/notif/__init__.py.md|__init__]] (function: belongs_to)
- [[notif-server/notif/python/notif/__init__.py.md|_dispatch]] (function: belongs_to)
- [[notif-server/notif/python/notif/__init__.py.md|_load_lib]] (function: belongs_to)
- [[notif-server/notif/python/notif/__init__.py.md|close]] (function: belongs_to)
- [[notif-server/notif/python/notif/__init__.py.md|send]] (function: belongs_to)
- [[notif-server/notif/python/notif/__init__.py.md|send_alert]] (function: belongs_to)
- [[notif-server/notif/python/notif/__init__.py.md|send_with_attachment]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
