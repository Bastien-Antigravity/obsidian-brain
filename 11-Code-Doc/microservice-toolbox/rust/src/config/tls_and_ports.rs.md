---
source: microservice-toolbox/rust/src/config/tls_and_ports.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:43.524459
---

# Mirror: tls_and_ports.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/config/tls_and_ports.rs`.

> **Essential Process**:
> ! Defines LocalTLSConfig X.509 mTLS configuration parsing and startup unique-port ! collision validation helpers extracted from AppConfig in config/loader.rs. ! ! DATA FLOW: ! 1. Input: YAML `local:` mappings and `AppConfig` capability endpoints. ! 2. Logic: Extracts trimmed TLS paths, verifies client mTLS flags, and checks unique IP:Port pairs. ! 3. Output: `LocalTLSConfig` structs and `Result<(), String>` port validation results. ! ! KEY PARAMETERS: ! - cert_file / key_file / ca_file: Service-private X.509 PEM paths. ! - verify_client: Optional override controlling mTLS peer certificate verification. use serde::{Deserialize, Serialize}; use serde_yml::Value; use std::collections::HashMap; use crate::config::loader::AppConfig;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
