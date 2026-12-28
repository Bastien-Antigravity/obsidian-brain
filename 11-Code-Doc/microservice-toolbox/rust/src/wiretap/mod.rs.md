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
- [[microservice-toolbox/cpp/include/microservice_toolbox/wiretap/WireTap.hpp.md|ChAccum]] (struct: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/wiretap/WireTap.hpp.md|EdgeAccum]] (struct: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/wiretap/WireTap.hpp.md|RemoteReporterState]] (struct: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|get_auth_token]] (function: calls) — *Returns the configured M2M Bearer token.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|get_instance_id]] (function: calls) — *Returns the unique per-process WireTap reporter instance identifier.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.decrypt_secret]] (method: calls) — *Uses the hardened distributed-config engine for cross-language consistency.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.drop]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_listen_addr]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_local]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_local_tls_config]] (method: calls) — *Precedence: `local.<service_key>.tls` (exact, then '-'/'_' normalized) -> `local.tls`.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_value]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.set_logger]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig]] (struct: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|ConfigMode.as_str]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (imports)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|CallerCaptureLogger.push]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|Logger]] (trait: calls) — *the real Rust caller file and line even through `Arc<dyn Logger>` dynamic dispatch.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|NoOpLogger.warning]] (method: calls)
- [[microservice-toolbox/rust/src/utils/logger.rs.md|ensure_safe_logger]] (function: calls) — *Ensures a valid logger is returned, falling back to a shared zero-alloc `NoOpLogger` singleton.*
- [[microservice-toolbox/rust/src/utils/logger.rs.md|logger.rs]] (imports)
- [[microservice-toolbox/rust/src/utils/mod.rs.md|mod.rs]] (imports)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicChannelEntry.new]] (method: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicChannelEntry.record]] (method: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|AtomicEdgeEntry]] (struct: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|ChannelMetric]] (struct: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|DEFAULT_REPORTER_TTL_MS]] (constant: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|EdgeReport]] (struct: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|IngestPayload]] (struct: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|IngestResponse]] (struct: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|MAX_CHANNELS_PER_EDGE]] (constant: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|MAX_EDGES]] (constant: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|MAX_PAYLOAD_SUMMARY_BYTES]] (constant: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|MAX_REPORTERS]] (constant: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|OVERFLOW_CHANNEL_NAME]] (constant: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|ReporterHealth]] (struct: calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|models.rs]] (imports)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|models.rs]] (same_package)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (calls)
- [[microservice-toolbox/rust/src/teleremote/client.rs.md|client.rs]] (imports)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|ChAccum]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|EdgeAccum]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|RemoteReporterState]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|ReporterState]] (struct: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|boot_nonce]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|build_https_client_config]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|build_instance_id]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|configure_from_config]] (function: belongs_to) — *Zero silent fallback: reads web_interface address and wiretap_enabled strictly from AppConfig.*
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|format_iso]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_auth_token]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_auth_token_lock]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_edges_registry]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_hub_url]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_instance_id]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_instance_id_lock]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_local_service]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_local_service_lock]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_local_service_name]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_logger]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_remote_reporters]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|get_web_hub_url]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|is_enabled]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|local_edges_snapshot]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|merge_batch_into]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|merge_remote_payload]] (function: belongs_to) — *Keys by unique instance_id (falling back to service_id / reporter) and enforces MAX_REPORTERS.*
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|merge_remote_snapshot]] (function: belongs_to) — *the "_legacy_remote" bucket, upserting each edge key faithfully (including active_conns == 0).*
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|normalize_remote_edges]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|normalize_service_id]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|post_ingest_once]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|record_event]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|record_event_with_conn_delta]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|reporter_ctl]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|reporter_health]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|reporter_loop]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|reset]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_auth_token]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_ca_file]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_enabled]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_instance_id]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_local_service]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_local_service_name]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_logger]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_reporter_ttl]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|set_web_hub_url]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|should_sample]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|shutdown_reporter]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|snapshot]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|wiretap_ca_file_lock]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|wiretap_logger_lock]] (function: belongs_to)
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|yaml_scalar_to_string]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
