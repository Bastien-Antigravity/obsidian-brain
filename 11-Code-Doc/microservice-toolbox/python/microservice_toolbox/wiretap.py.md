---
source: microservice-toolbox/python/microservice_toolbox/wiretap.py
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-11-07 14:41:18.172252
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: wiretap.py

## 📝 Description
Automatically generated mirror for `microservice-toolbox/python/microservice_toolbox/wiretap.py`.

> **Essential Process**:
> Provides a distinct, switchable real-time transport telemetry wrapper ("WireTap") for Python microservices (SafeSocket, gRPC, FastMCP/SSE, NATS, PostgreSQL/ChromaDB). Tracks inter-service and external client connections and segregated information channels under thread-safe synchronization, with power-of-two bitmask sampling, bounded edge/channel cardinality, per-reporter remote aggregation, and credential redaction.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|connection.py]] (calls)
- [[microservice-toolbox/python/microservice_toolbox/conn_manager/connection.py.md|connection.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|client.py]] (calls)
- [[microservice-toolbox/python/microservice_toolbox/teleremote/client.py.md|client.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|DEFAULT_REPORTER_TTL_SEC]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|MAX_CHANNELS_PER_EDGE]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|MAX_EDGES]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|MAX_PAYLOAD_SUMMARY_BYTES]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|MAX_REPORTERS]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|OVERFLOW_CHANNEL_NAME]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_BEARER_SECRET_RE]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_KV_SECRET_RE]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_REDACTED_ENC_TOKEN]] (constant: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_build_instance_id]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_evict_oldest_inactive_edge_locked]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_format_iso_ts]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_kv_replace]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_local_edges_snapshot_locked]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_merge_batch]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_needs_redaction_scan]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_normalize_remote_edges]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|_reporter_loop]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|configure_from_config]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|get_auth_token]] (function: belongs_to) — *Returns the configured M2M Bearer token.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|get_instance_id]] (function: belongs_to) — *Returns the unique per-process WireTap reporter instance identifier.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|get_local_service]] (function: belongs_to) — *Returns the canonical service identifier for this Python process.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|get_reporter_health]] (function: belongs_to) — *Returns snapshot of WireTap background reporter health metrics.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|get_web_hub_url]] (function: belongs_to) — *Returns the configured base HTTP/HTTPS URL for the central WireTap ingestion hub.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|is_enabled]] (function: belongs_to) — *Returns whether real-time connection tracking is active.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|merge_remote_payload]] (function: belongs_to) — *Stores/replaces the authoritative edge snapshot for a single reporting process instance.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|merge_remote_snapshot]] (function: belongs_to) — *Upserts an anonymous batch of remote EdgeReport dicts into '_legacy_remote'.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|normalize_service_id]] (function: belongs_to) — *Normalizes arbitrary service or component names into canonical mesh IDs.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|record_event]] (function: belongs_to)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|reset]] (function: belongs_to) — *Clears all recorded local edges and remote reporter snapshots (useful for unit tests).*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|sanitize_payload_summary]] (function: belongs_to) — *Redacts ENC(...), Bearer tokens, and sensitive credential key-value pairs,*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|set_auth_token]] (function: belongs_to) — *Sets the optional M2M Bearer token sent to the WireTap ingestion hub.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|set_enabled]] (function: belongs_to) — *Switches real-time connection tracking ON or OFF.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|set_instance_id]] (function: belongs_to) — *Overrides the unique per-process WireTap reporter instance identifier.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|set_local_service]] (function: belongs_to) — *Sets the canonical service identifier for this Python process.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|set_logger]] (function: belongs_to) — *Binds an optional 11-level Logger for 60s-throttled WireTap background push failure warnings.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|set_reporter_ttl]] (function: belongs_to) — *Sets expiration TTL (seconds) for remote reporter snapshots (<= 0 disables expiry).*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|set_web_hub_url]] (function: belongs_to) — *Sets the base HTTP/HTTPS URL for the central WireTap ingestion hub.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|should_sample]] (function: belongs_to) — *Power-of-two thread-local bitmask sampler (mask == 0 always returns True).*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|shutdown_reporter]] (function: belongs_to) — *Deterministically stops the background WireTap reporter daemon thread if running.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|snapshot]] (function: belongs_to) — *Returns a deterministic list of EdgeReport dicts aggregating local + live remote reporters.*
- [[microservice-toolbox/rust/src/wiretap/mod.rs.md|mod.rs]] (calls)
- [[microservice-toolbox/rust/src/wiretap/models.rs.md|models.rs]] (calls)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
