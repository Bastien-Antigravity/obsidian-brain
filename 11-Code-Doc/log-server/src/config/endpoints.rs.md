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
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_grpc_listen_addr]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig.get_listen_addr]] (method: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|AppConfig]] (struct: calls)
- [[microservice-toolbox/rust/src/config/loader.rs.md|load_config]] (function: calls) — *Initializes a configuration loader following the Microservice Toolbox 'Hierarchy of Truth'.*
- [[microservice-toolbox/rust/src/config/loader.rs.md|loader.rs]] (imports)

### 🔌 Consumers (Inbound)
- [[log-server/src/config/endpoints.rs.md|Endpoint]] (struct: belongs_to)
- [[log-server/src/config/endpoints.rs.md|ServiceEndpoints]] (struct: belongs_to)
- [[log-server/src/config/endpoints.rs.md|parse_host_port]] (function: belongs_to) — *Parse a `host:port` (or `[ipv6]:port`) endpoint string verbatim without silent fallbacks.*
- [[log-server/src/config/endpoints.rs.md|resolve_config_profile]] (function: belongs_to) — *Resolves the configuration profile based on `CONFIG_PROFILE` or runtime environment (`DOCKER_ENV=true`).*
- [[log-server/src/config/endpoints.rs.md|resolve_service_addrs]] (function: belongs_to) — *Resolve TCP and gRPC endpoints verbatim from `AppConfig`.*
- [[log-server/src/config/endpoints.rs.md|test_parse_host_port_preserves_host_verbatim]] (function: belongs_to)
- [[log-server/src/config/endpoints.rs.md|test_resolve_service_addrs_fails_fast_when_missing]] (function: belongs_to)
- [[log-server/src/config/endpoints.rs.md|test_resolve_service_addrs_preserves_distinct_grpc_host]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
