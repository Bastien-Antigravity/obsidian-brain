---
source: universal-logger/unilog/rust/src/level.rs
workspace: universal-logger
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T11:28:53.445230
---

# Mirror: level.rs

## 📝 Description
Automatically generated mirror for `universal-logger/unilog/rust/src/level.rs`.

> **Essential Process**:
> ! Defines the canonical Bastien-Antigravity LogLevel enum for the Rust universal-logger ! crate and provides C integer conversion matching flexible-logger/src/models/level.go. ! ! DATA FLOW: ! 1. Maps canonical numeric severity codes (1..11) between Rust enum variants and libunilog C ABI. ! ! KEY PARAMETERS: ! - LogLevel: Canonical severity levels (Debug through Critical). use libc::c_int;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
