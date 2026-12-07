---
source: microservice-toolbox/rust/src/wiretap/models.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:43.850271
---

# Mirror: models.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/wiretap/models.rs`.

> **Essential Process**:
> ! Defines WireTap JSON wire contracts, cache-line aligned atomic accumulator structs, ! and ENC(...) secret-redacting payload summary sanitization for Rust services. ! ! DATA FLOW: ! 1. Input: Raw payload summaries and telemetry event metrics. ! 2. Logic: Redacts ENC(...) blocks, truncates UTF-8 safely to 256 bytes, and accumulates relaxed atomics. ! 3. Output: Serializable ChannelMetric, EdgeReport, IngestPayload, and IngestResponse structs. ! ! KEY PARAMETERS: ! - MAX_PAYLOAD_SUMMARY_BYTES: Maximum byte length retained per payload summary (256B). use serde::{Deserialize, Serialize}; use std::collections::HashMap; use std::sync::atomic::{AtomicBool, AtomicI64, AtomicU64, Ordering}; use std::sync::{Arc, RwLock};

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
