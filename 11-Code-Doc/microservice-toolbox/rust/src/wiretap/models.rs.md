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
> ! Defines WireTap JSON wire contracts, cache-line aligned atomic accumulator structs, ! cardinality bounds, and secret-redacting payload summary sanitization for Rust services. ! ! DATA FLOW: ! 1. Input: Raw payload summaries and telemetry event metrics. ! 2. Logic: Redacts ENC(...), Bearer tokens, and credential key-value fragments, !    truncates UTF-8 safely to 256 bytes, and accumulates relaxed atomics. ! 3. Output: Serializable ChannelMetric, EdgeReport, IngestPayload, and IngestResponse structs. ! ! KEY PARAMETERS: ! - MAX_PAYLOAD_SUMMARY_BYTES: Maximum byte length retained per payload summary (256B). ! - MAX_EDGES / MAX_CHANNELS_PER_EDGE: Hard telemetry cardinality caps preventing OOM. use regex::{Captures, Regex}; use serde::{Deserialize, Serialize}; use std::collections::HashMap; use std::sync::atomic::{AtomicBool, AtomicI64, AtomicU64, Ordering}; use std::sync::{Arc, OnceLock, RwLock};

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|MAX_CHANNELS_PER_EDGE]] (constant: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|MAX_EDGES]] (constant: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|MAX_PAYLOAD_SUMMARY_BYTES]] (constant: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|MAX_REPORTERS]] (constant: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|OVERFLOW_CHANNEL_NAME]] (constant: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|sanitize_payload_summary]] (function: calls) — *Redacts ENC(...), Bearer tokens, and sensitive credential key-value pairs,*
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicChannelEntry.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicChannelEntry.record]] (method: defines_method)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicEdgeEntry.new]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|mod.rs]] (calls)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|mod.rs]] (same_package)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicChannelEntry.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicChannelEntry.record]] (method: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicChannelEntry]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicChannelEntry]] (struct: defines_method)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicEdgeEntry.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicEdgeEntry]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicEdgeEntry]] (struct: defines_method)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|ChannelMetric]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|DEFAULT_REPORTER_TTL_MS]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|EdgeReport]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|IngestPayload]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|IngestResponse]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|MAX_CHANNELS_PER_EDGE]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|MAX_EDGES]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|MAX_PAYLOAD_SUMMARY_BYTES]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|MAX_REPORTERS]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|OVERFLOW_CHANNEL_NAME]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|REDACTED_ENC_TOKEN]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|ReporterHealth]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|bearer_secret_re]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|contains_ascii_fold]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|kv_secret_re]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|may_contain_secret]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|sanitize_payload_summary]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
