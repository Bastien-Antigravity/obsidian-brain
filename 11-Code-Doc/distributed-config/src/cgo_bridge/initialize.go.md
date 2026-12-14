---
microservice: distributed-config
type: note
status: active
tags:
- '#service/distributed-config'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `distributed-config/src/cgo_bridge/initialize.go`.

> **Essential Process**:
> CGO session manager tracking active library instances with lock-free atomic per-session reference counting and deterministic non-blocking shutdown drainage. Boundary Failure Policy: NewE fails fast on initialization errors returning handle 0; Close removes the handle, cancels active network operations, and drains outstanding callers without holding the global FacadeMu lock.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/distributed_config.go.md|distributed_config.go]] (imports)
- [[distributed-config/src/cgo_bridge/sanitizer.go.md|sanitizeString]] (function: calls) — *that might have leaked through the FFI boundary.*
- [[distributed-config/src/cgo_bridge/sanitizer.go.md|sanitizer.go]] (same_package)
- [[distributed-config/src/factory/config_factory.go.md|NewStrategy]] (function: calls)
- [[distributed-config/src/factory/config_factory.go.md|config_factory.go]] (imports)

### 🔌 Consumers (Inbound)
- [[distributed-config/cmd/libdistconf/main.go.md|main.go]] (calls)
- [[distributed-config/cmd/libdistconf/main.go.md|main.go]] (imports)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|bridge_test.go]] (calls)
- [[distributed-config/src/cgo_bridge/bridge_test.go.md|bridge_test.go]] (same_package)
- [[distributed-config/src/cgo_bridge/initialize.go.md|Close]] (function: belongs_to)
- [[distributed-config/src/cgo_bridge/initialize.go.md|ConfigSession]] (struct: belongs_to) — *ConfigSession holds the state and atomic reference-counted lifecycle for a single FFI session.*
- [[distributed-config/src/cgo_bridge/initialize.go.md|New]] (function: belongs_to) — *the exact initialization error on failure (with handle 0).*
- [[distributed-config/src/cgo_bridge/stress_test.go.md|stress_test.go]] (calls)
- [[distributed-config/src/cgo_bridge/stress_test.go.md|stress_test.go]] (same_package)
<!-- SYNC:END -->
