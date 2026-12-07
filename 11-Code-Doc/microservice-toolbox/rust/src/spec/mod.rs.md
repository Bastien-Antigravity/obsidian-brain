---
source: microservice-toolbox/rust/src/spec/mod.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:45.656048
---

# Mirror: mod.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/spec/mod.rs`.

> **Essential Process**:
> ! Public facade for the microservice-toolbox Rust OpenMFE specification, Exchange ! Contract extraction, dynamic AppConfig resolution, and web-interface publisher ! subsystem, preserving 100% backward-compatible `microservice_toolbox::spec::*` exports. ! ! DATA FLOW: ! 1. Submodules (models, contracts_extract, builder, publisher) -> Flat crate re-exports ! 2. External services import `microservice_toolbox::spec::*` without path changes ! ! KEY PARAMETERS: ! - models: ServiceSpec, ExchangeContract, ContractsEnvelope, and topology structs. ! - contracts_extract: Protobuf and Cap'n Proto IDL operation extractors. ! - builder: Fail-fast ServiceSpec builder and Docker MFE URL resolver. ! - publisher: Sync, background, and LifecycleManager-wired spec registration. pub mod builder; pub mod contracts_extract; pub mod models; pub mod publisher;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
