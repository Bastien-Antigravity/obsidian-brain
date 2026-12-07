---
source: microservice-toolbox/rust/src/spec/builder.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:45.071961
---

# Mirror: builder.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/spec/builder.rs`.

> **Essential Process**:
> ! Builds and validates ServiceSpec payloads from AppConfig with strict fail-fast ! metadata checks, dynamic endpoint/port/version resolution, and Docker MFE URL ! rewriting for browser reachability. ! ! FAILURE POLICY: ! Fail-Fast — returns explicit Err immediately if any required metadata field, ! capability port, framing placeholder port, or AppConfig version is missing. ! ! DATA FLOW: ! 1. AppConfig + capability + base ServiceSpec -> Strict field validation ! 2. Dynamic TCP/REST/gRPC port & version lookup -> Framing interpolation & MFE URL rewrite ! 3. Auto-populated NavRoute, Canvas, and Health defaults -> Validated ServiceSpec ! ! KEY PARAMETERS: ! - app_config: Active AppConfig for capability host/port/version/public IP resolution. ! - capability: Capability key in AppConfig e.g. "config_server". ! - base: Microservice-provided ServiceSpec containing domain metadata. use crate::config::loader::AppConfig; use crate::spec::models::ServiceSpec;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
