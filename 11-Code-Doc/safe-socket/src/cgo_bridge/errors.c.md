---
microservice: safe-socket
type: note
status: active
tags:
- '#service/safe-socket'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `safe-socket/src/cgo_bridge/errors.c`.

> **Essential Process**:
> Manages thread-local C error string storage for the CGO FFI bridge, providing safe getter, setter, and deallocation primitives across Darwin and Linux ABIs.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/cgo_bridge/helpers.h.md|helpers.h]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/cmd/libsafesocket/main.go.md|main.go]] (calls)
- [[safe-socket/src/cgo_bridge/errors.c.md|free_socket_error]] (function: belongs_to)
- [[safe-socket/src/cgo_bridge/errors.c.md|get_socket_error]] (function: belongs_to)
- [[safe-socket/src/cgo_bridge/errors.c.md|set_socket_error]] (function: belongs_to)
<!-- SYNC:END -->
