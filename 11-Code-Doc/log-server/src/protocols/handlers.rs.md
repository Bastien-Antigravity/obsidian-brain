---
source: log-server/src/protocols/handlers.rs
workspace: log-server
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:06.970481
---

# Mirror: handlers.rs

## 📝 Description
Automatically generated mirror for `log-server/src/protocols/handlers.rs`.

> **Essential Process**:
> ! Binary protocol decoding and message validation handlers. Unpacks Cap'n Proto ! messages from SafeSocket frames and translates gRPC payloads into LogPacket instances ! for single-authority FIFO sequencing inside LogWriter. ! ! DATA FLOW: ! 1. SafeSocket bytes -> Cap'n Proto Reader -> LogEntry ! 2. gRPC ProtoLogRequest -> LogEntry ! 3. LogEntry -> LogPacket -> writer_tx (sequenced authoritatively by LogWriter) ! ! KEY PARAMETERS: ! - identify_client_from_handshake: Extracts sender identity from initial connection. ! - handle_tcp_message: Unpacks packed Cap'n Proto bytes into LogPacket. ! - handle_grpc_message: Enqueues gRPC LogEntry into writer_tx FIFO channel. use crate::models::log_entry::LogEntry; use crate::models::log_packet::LogPacket; use capnp::{message::ReaderOptions, serialize, serialize_packed}; use tokio::sync::mpsc; use crate::protocols::capnp::logger_msg as capnp_protocol;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
