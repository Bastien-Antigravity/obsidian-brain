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
> ! Declares raw C ABI FFI bindings to libunilog (UniLog_* and DistConf_*) and manages ! thread-safe Rust callback trampolines for live config and notification updates. ! ! DATA FLOW: ! 1. Receives C pointers across the FFI boundary from Go c-shared libunilog. ! 2. Dispatches UTF-8 JSON payloads to registered Rust closures via Arc clones. ! ! KEY PARAMETERS: ! - GLOBAL_CONFIG_CB: Thread-safe callback slot for live configuration updates. ! - GLOBAL_NOTIF_CB: Thread-safe callback slot for local notification callbacks. use libc::{c_char, c_int, uintptr_t}; use once_cell::sync::Lazy; use std::ffi::CStr; use std::sync::{Arc, Mutex};

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
