---
source: microservice-toolbox/rust/src/spec/contracts_extract.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:44.757501
---

# Mirror: contracts_extract.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/spec/contracts_extract.rs`.

> **Essential Process**:
> ! Provides Exchange Contract helpers and static IDL schema extractors for ! Protobuf (.proto) and Cap'n Proto (.capnp) definitions with polyglot parity ! across Go, Python, Rust, C++, and C. ! ! DATA FLOW: ! 1. Raw .proto / .capnp IDL text or address strings -> Extractor functions ! 2. Parsed ContractOperation vectors & UTC-stamped ContractsEnvelope ! ! KEY PARAMETERS: ! - proto_text: Raw .proto IDL source text. ! - capnp_text: Raw .capnp schema text (e.g., LOGGER_CAPNP_SCHEMA). ! - addr: Network host:port string for port/display normalization. use crate::spec::models::{ContractOperation, ContractsEnvelope, ExchangeContract}; use chrono::SecondsFormat; use regex::Regex; use std::path::Path;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
