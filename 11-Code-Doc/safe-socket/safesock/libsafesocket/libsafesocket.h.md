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

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/cgo_bridge/helpers.h.md|helpers.h]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/safesock/cpp/SafeSocket.hpp.md|SafeSocket.hpp]] (imports)
- [[safe-socket/safesock/libsafesocket/libsafesocket.h.md|GO_CGO_EXPORT_PROLOGUE_H]] (macro: belongs_to) — *ifndef GO_CGO_EXPORT_PROLOGUE_H*
- [[safe-socket/safesock/libsafesocket/libsafesocket.h.md|GO_CGO_PROLOGUE_H]] (macro: belongs_to) — *line 1 "cgo-gcc-export-header-prolog"*
<!-- SYNC:END -->
