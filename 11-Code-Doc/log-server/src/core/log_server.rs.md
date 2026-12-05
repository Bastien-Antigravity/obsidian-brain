---
source: log-server/src/core/log_server.rs
workspace: log-server
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:05.960740
---

# Mirror: log_server.rs

## 📝 Description
Automatically generated mirror for `log-server/src/core/log_server.rs`.

> **Essential Process**:
> ! Main log server orchestrator coordinating TCP socket (Cap'n Proto) and ! high-throughput gRPC (HTTP/2) with single-authority FIFO asynchronous file writing, ! rotation, and real-time broadcast streaming. ! ! DATA FLOW: ! 1. TCP/gRPC clients -> writer_tx FIFO channel ! 2. WriterTask sequences and flushes ordered batches to files and updates LogRingBuffer ! 3. gRPC StreamLogs -> ring_buffer broadcast -> real-time HTTP/2 stream ! ! KEY PARAMETERS: ! - name: Microservice identity ("log_server"). ! - host / port: TCP socket binding (default 0.0.0.0:9020). ! - grpc_port: gRPC bridge endpoint (default 9021). use microservice_toolbox::config::loader::AppConfig; use std::sync::Arc; use crate::config::Config; use crate::core::ring_buffer::LogRingBuffer; use crate::core::log_writer::LogWriter; use crate::line_str; use crate::servers::grpc_server::LogBridgeGateway; use crate::servers::tcp_server::TcpServer; use crate::utils::terminal_ui::print_internal_log; / Main log server orchestrator pub struct LogServer { name: String, config: Config, writer: Arc<LogWriter>, enable_grpc: bool, app_config: Option<Arc<AppConfig>>, }

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
