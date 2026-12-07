---
source: universal-logger/unilog/rust/src/macros.rs
workspace: universal-logger
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T11:28:53.688014
---

# Mirror: macros.rs

## 📝 Description
Automatically generated mirror for `universal-logger/unilog/rust/src/macros.rs`.

> **Essential Process**:
> ! Exports compile-time caller-site logging macros (unilog_debug! through unilog_critical!) ! that capture file!(), line!(), and module_path!() before delegating to UniLog. ! ! DATA FLOW: ! 1. Expands caller macro invocations with source location metadata. ! 2. Invokes $logger.log_with_metadata with the matching canonical $crate::LogLevel. ! ! KEY PARAMETERS: ! - $logger: Reference to an initialized UniLog instance. ! - $msg: Log message string slice.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
