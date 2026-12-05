---
source: log-server/src/config/settings.rs
workspace: log-server
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:07.995843
---

# Mirror: settings.rs

## 📝 Description
Automatically generated mirror for `log-server/src/config/settings.rs`.

> **Essential Process**:
> ! Log server configuration structure holding host, TCP socket port, gRPC port, ! and dynamic hardware durability barrier (fsync) configuration. ! ! DATA FLOW: ! 1. CLI / Environment / standalone.yaml -> Config::new() -> parse_fsync_config() ! 2. Config injected into TCP and gRPC Server components and LogWriter ! ! KEY PARAMETERS: ! - name: Service name (default "log_server"). ! - host: Network bind address for TCP server. ! - port: TCP socket port. ! - grpc_host: Network bind address for gRPC bridge. ! - grpc_port: gRPC bridge port. ! - sync_on_flush: Atomic hardware durability barrier (default false: OS page cache). use std::sync::atomic::{AtomicBool, Ordering}; use std::sync::Arc; use microservice_toolbox::config::loader::AppConfig; pub const DEFAULT_MAX_CONNECTIONS: usize = 1024; / Server configuration [derive(Clone)] pub struct Config { pub name: String, pub version: String, pub host: String, pub port: u16, pub grpc_host: String, pub grpc_port: u16, pub sync_on_flush: Arc<AtomicBool>, pub max_connections: usize, }

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
