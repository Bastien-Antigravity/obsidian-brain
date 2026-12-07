---
source: microservice-toolbox/rust/src/spec/publisher.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:45.073933
---

# Mirror: publisher.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/spec/publisher.rs`.

> **Essential Process**:
> ! Publishes validated ServiceSpec payloads to web-interface over HTTP ! (/api/v1/register) with bounded timeouts, exponential backoff plus jitter, ! periodic 30-second re-registration heartbeats, and LifecycleManager shutdown hooks. ! ! FAILURE POLICY: ! Fail-Fast on missing web_interface capability or invalid ServiceSpec metadata; ! Retry-Backoff (500ms -> 30s with jitter) on transient transport errors. ! ! DATA FLOW: ! 1. AppConfig + capability + ServiceSpec -> Synchronous validation via build_spec_from_config ! 2. JSON payload -> POST /api/v1/register over bounded TcpStream (3s connect / 3s read) ! 3. Accepted HTTP 200/201 -> 30s heartbeat loop terminated cleanly via AtomicBool stop_flag ! ! KEY PARAMETERS: ! - app_config: Active AppConfig resolving web_interface listen address. ! - logger: Optional Universal Logger for registration and retry telemetry. ! - lm: Optional LifecycleManager registering graceful background cancellation. use crate::config::loader::AppConfig; use crate::spec::builder::build_spec_from_config; use crate::spec::models::ServiceSpec; use crate::utils::logger::Logger; use rand::Rng; use std::sync::Arc; use std::time::Duration; use tokio::io::{AsyncReadExt, AsyncWriteExt}; use tokio::net::TcpStream;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
