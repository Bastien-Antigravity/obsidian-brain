---
source: microservice-toolbox/rust/src/spec/models.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:44.755451
---

# Mirror: models.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/spec/models.rs`.

> **Essential Process**:
> ! Defines the declarative data models for microservice OpenMFE specifications, ! dependency topology edges, health checks, canvas hints, and Exchange Contracts ! serialized between Rust services and web-interface. ! ! DATA FLOW: ! 1. Microservice metadata -> ServiceSpec / ExchangeContract structs ! 2. Serde JSON serialization -> POST /api/v1/register & /api/v1/contracts ! ! KEY PARAMETERS: ! - ServiceSpec: Top-level microservice descriptor published to web-interface. ! - ExchangeContract: Typed wire-protocol contract with peers and operations. ! - ContractsEnvelope: Reliable UTC-stamped wrapper for runtime contract feeds. use serde::{Deserialize, Serialize}; use std::collections::HashMap;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
