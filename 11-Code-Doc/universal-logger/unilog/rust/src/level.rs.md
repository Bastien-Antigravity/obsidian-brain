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
> ! Defines the canonical Bastien-Antigravity LogLevel enum for the Rust universal-logger ! crate and provides C/Go integer conversions matching flexible-logger/src/models/level.go. ! ! DATA FLOW: ! 1. Maps canonical numeric severity codes (1..11) between Rust enum variants and libunilog C ABI. ! ! KEY PARAMETERS: ! - LogLevel: Canonical severity levels (Debug through Critical). use libc::c_int;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel.from_c_int]] (method: defines_method) — *Converts a raw C integer severity returned by libunilog into a canonical LogLevel.*
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel.from_raw]] (method: defines_method) — *Converts a raw GoInt (i64) severity returned by libunilog into a canonical LogLevel.*

### 🔌 Consumers (Inbound)
- [[universal-logger/unilog/python/unilog/facade.py.md|facade.py]] (calls)
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel.from_c_int]] (method: belongs_to) — *Converts a raw C integer severity returned by libunilog into a canonical LogLevel.*
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel.from_raw]] (method: belongs_to) — *Converts a raw GoInt (i64) severity returned by libunilog into a canonical LogLevel.*
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel]] (struct: belongs_to)
- [[universal-logger/unilog/rust/src/level.rs.md|LogLevel]] (struct: defines_method)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (calls)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (imports)
- [[universal-logger/unilog/rust/src/lib.rs.md|lib.rs]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
