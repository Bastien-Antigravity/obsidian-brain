---
source: log-server/src/config/endpoints.rs
workspace: log-server
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:08.392931
---

# Mirror: endpoints.rs

## 📝 Description
Automatically generated mirror for `log-server/src/config/endpoints.rs`.

> **Essential Process**:
> ! Resolves configured TCP and gRPC network endpoints verbatim from AppConfig ! and selects the active configuration profile from environment flags. ! ! DATA FLOW: ! 1. resolve_config_profile() -> profile name ("standalone" | "production" | CONFIG_PROFILE) ! 2. resolve_service_addrs(&AppConfig, name) -> validated ServiceEndpoints (tcp + grpc) ! ! KEY PARAMETERS: ! - CONFIG_PROFILE / DOCKER_ENV: Runtime environment selectors for profile resolution. ! - Endpoint / ServiceEndpoints: Parsed host and u16 port pairs without silent fallbacks. use microservice_toolbox::config::loader::AppConfig;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
