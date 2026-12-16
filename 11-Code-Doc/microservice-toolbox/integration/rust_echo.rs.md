---
source: microservice-toolbox/integration/rust_echo.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-16T11:09:20.367143+00:00
---

# Mirror: rust_echo.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/integration/rust_echo.rs`.

> **Essential Process**:
> ! Rust ManagedConnection SafeSocket echo probe verifying authoritative libsafesocket ! wire interoperability, Write/Receive roundtrip, and WireTap SAFESOCKET telemetry. ! Failure policy: Fail-Fast with non-zero exit status on wire or telemetry mismatch. ! ! DATA FLOW: ! CLI port -> NetworkManager::connect_with_retry -> write -> receive -> close -> Assert WireTap snapshot ! ! KEY PARAMETERS: ! - env::args()[1]: Loopback TCP port of the Go SafeSocket echo server. use microservice_toolbox::conn_manager::manager::NetworkManager; use microservice_toolbox::wiretap; use std::io::Write; use std::time::Duration;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
