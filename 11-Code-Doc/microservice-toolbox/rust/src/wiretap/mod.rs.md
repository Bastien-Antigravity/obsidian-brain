---
source: microservice-toolbox/rust/src/wiretap/mod.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-11-07 21:44:11.623817
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: mod.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/wiretap/mod.rs`.

> **Essential Process**:
> High-performance WireTap transport telemetry engine for Rust using RwLock-backed bounded registries and cache-line aligned atomic counters. Aggregates inter-service and external network connections, enforces cardinality bounds, isolates per-reporter remote snapshots with TTL expiration, and flushes to web-interface with M2M auth.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.drop]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_listen_addr]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_local]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_value]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig]] (struct: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|LocalTLSConfig.is_empty]] (method: calls) — *Semantic helper to match Go LoadConfigWithLogger().*
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (imports)
- [[microservice-toolbox/rust/src/config/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicChannelEntry.new]] (method: defines_method)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicChannelEntry.record]] (method: defines_method)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicEdgeEntry.new]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (calls)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (imports)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicChannelEntry.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicChannelEntry.record]] (method: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicChannelEntry]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicChannelEntry]] (struct: defines_method)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicEdgeEntry.new]] (method: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicEdgeEntry]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|AtomicEdgeEntry]] (struct: defines_method)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|ChannelMetric]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|EdgeReport]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|IngestPayload]] (struct: belongs_to) — *Replaces the authoritative snapshot for a single reporting process instance.*
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|IngestResponse]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|MAX_PAYLOAD_SUMMARY_BYTES]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|REDACTED_ENC_TOKEN]] (constant: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|configure_from_config]] (function: belongs_to) — *Zero silent fallback: reads web_interface address and wiretap_enabled strictly from AppConfig.*
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|format_iso]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_edges_registry]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_hub_url]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_local_service]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_local_service_lock]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_local_service_name]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_web_hub_url]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|is_enabled]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|merge_remote_snapshot]] (function: belongs_to) — *the "_legacy_remote" bucket, upserting each edge key faithfully (including active_conns == 0).*
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|normalize_service_id]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|post_ingest_once]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|record_event]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|record_event_with_conn_delta]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|reporter_loop]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|reset]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|sanitize_payload_summary]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_enabled]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_local_service]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_local_service_name]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_web_hub_url]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|should_sample]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|snapshot]] (function: belongs_to) — *and external network connections, enforces cardinality bounds, isolates per-reporter*
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|yaml_scalar_to_string]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
