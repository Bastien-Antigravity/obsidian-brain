---
source: universal-logger/unilog/rust/src/ffi.rs
workspace: universal-logger
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T11:28:53.441538
---

# Mirror: ffi.rs

## 📝 Description
Automatically generated mirror for `universal-logger/unilog/rust/src/ffi.rs`.

> **Essential Process**:
> ! Declares raw C ABI FFI bindings to libunilog (UniLog_* and DistConf_*) and manages ! per-session handle-keyed Rust callback registries with panic containment across FFI. ! ! DATA FLOW: ! 1. Receives handle-tagged C pointers across the FFI boundary from Go c-shared libunilog. ! 2. Looks up the exact session closure by handle, releases the registry lock, and invokes it under catch_unwind. ! ! KEY PARAMETERS: ! - CONFIG_CALLBACKS: Per-handle callback registry for live configuration updates. ! - NOTIF_CALLBACKS: Per-handle callback registry for local notification callbacks. use libc::{c_char, c_int, size_t, uintptr_t}; use once_cell::sync::Lazy; use std::collections::HashMap; use std::ffi::CStr; use std::panic::{catch_unwind, AssertUnwindSafe}; use std::sync::{Arc, Mutex};

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[universal-logger/unilog/rust/src/ffi.rs.md|UNILOG_ABI_VERSION]] (constant: belongs_to)
- [[universal-logger/unilog/rust/src/ffi.rs.md|UNILOG_OK]] (constant: belongs_to)
- [[universal-logger/unilog/rust/src/ffi.rs.md|c_callback_bridge_ex]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/ffi.rs.md|c_notif_callback_bridge_ex]] (function: belongs_to)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (calls)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (imports)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
