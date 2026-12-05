---
source: log-server/src/core/log_writer.rs
workspace: log-server
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:05.964369
---

# Mirror: log_writer.rs

## 📝 Description
Automatically generated mirror for `log-server/src/core/log_writer.rs`.

> **Essential Process**:
> ! Asynchronous single-authority FIFO file writer and rotation coordinator. Assigns ! monotonic sequence numbers upon channel dequeue, drains bursts into contiguous batches, ! flushes transactionally to _main.log, handles size-based rotation, and feeds the ! in-memory circular ring buffer in exact persistence order. ! ! DATA FLOW: ! 1. LogPacket stream from MPSC channel (FIFO arrival order) ! 2. Single-authority sequence assignment and burst draining up to batch_size ! 3. Transactional disk batch write, rotation check, and flush ! 4. Committed LogRingBuffer publication and non-blocking background console dispatch ! ! KEY PARAMETERS: ! - max_file_bytes: 10MB per log chunk before rotation. ! - backup_count: Number of historical rotated log files preserved (default 10). cli:allow-print ! - gap_timeout_ms: Periodic flush interval clamping window in milliseconds. use crate::core::log_formatter::{colorize_formatted_line, format_log_message}; use crate::core::transactional_writer::TransactionalFileWriter; use crate::models::log_entry::LogEntry; use crate::models::log_packet::LogPacket; use crate::utils::helpers::{get_hostname, get_utc_timestamp}; use std::path::PathBuf; use std::sync::atomic::{AtomicBool, AtomicU64, Ordering}; use std::sync::Arc; use tokio::sync::mpsc; static DROPPED_CONSOLE_LOGS: AtomicU64 = AtomicU64::new(0); / Returns total count of console messages skipped due to slow terminal backpressure pub fn get_dropped_console_logs() -> u64 { DROPPED_CONSOLE_LOGS.load(Ordering::Relaxed) } / Log writer configuration [derive(Clone)] pub struct WriterConfig { pub initial_batch_size: usize, pub buffer_size: usize, pub max_retries: usize, pub retry_delay_ms: u64, pub max_file_bytes: u64, pub backup_count: usize, pub gap_timeout_ms: u64, pub sync_on_flush: Arc<AtomicBool>, pub console_echo: bool, }

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
