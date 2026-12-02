---
microservice: log-server
type: note
status: active
tags:
- '#service/log-server'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `log-server/src/core/log_formatter.rs`.

> **Essential Process**:
> ! High-performance log message formatting with fixed-width column alignment, ! optional ANSI coloring, and structured metadata tail. ! ! DATA FLOW: ! 1. LogEntry fields -> format_log_message() ! 2. Column formatting and optional ANSI color injection ! 3. Formatted string output (console or disk persistence) ! ! KEY PARAMETERS: ! - use_color: True for stdout ANSI coloration, false for disk persistence. ! - Fixed-width column padding for timestamp, host, logger, level, file, func, line. use crate::utils::helpers::truncate; use std::fmt::Write; / Unified log message formatting - single-buffer allocation path used by both protocols [allow(clippy::too_many_arguments)] pub fn format_log_message( timestamp: &str, hostname: &str, logger_name: &str, level: &str, module: &str, filename: &str, function_name: &str, line_number: &str, message: &str, path_name: &str, process_id: &str, process_name: &str, thread_id: &str, thread_name: &str, service_name: &str, stack_trace: &str, use_color: bool, ) -> String { let mut out = String::with_capacity(160 + message.len() + stack_trace.len()); 1. Basic 8 columns (Fixed width) let _ = write!( out, "{:<33} {:<12} {:<22} ", timestamp, truncate(hostname, 12), truncate(logger_name, 22), ); if use_color { out.push_str(&crate::utils::terminal_ui::colorize_level(level)); } else { let _ = write!(out, "{:<10}", truncate(level, 10)); } let _ = write!( out, " {:<20} {:<25} {:<6} {}", truncate(filename, 20), truncate(function_name, 25), truncate(line_number, 6), message ); 2. Extra metadata (key=value) written directly into `out` without intermediate Vec<String> let mut has_meta = false; let mut append_meta = |key: &str, val: &str| { if !val.is_empty() { if !has_meta { out.push_str(" [metadata: "); has_meta = true; } else { out.push(' '); } out.push_str(key); out.push('='); out.push_str(val); } }; append_meta("mod", module); append_meta("path", path_name); append_meta("pid", process_id); append_meta("pname", process_name); append_meta("tid", thread_id); append_meta("tname", thread_name); append_meta("svc", service_name); if !stack_trace.is_empty() { if !has_meta { out.push_str(" [metadata: stack="); has_meta = true; } else { out.push_str(" stack="); } for (i, line) in stack_trace.split('
').enumerate() { if i > 0 { out.push_str(" | "); } out.push_str(line); } } if has_meta { out.push(']'); } out }

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[log-server/src/core/ring_buffer.rs.md|LogRingBuffer.push]] (method: calls) — *Push a new log entry into the circular buffer and broadcast to live subscribers*
- [[log-server/src/core/ring_buffer.rs.md|ring_buffer.rs]] (same_package)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocket.split]] (method: calls) — *Split into its component halves*
- [[log-server/src/utils/helpers.rs.md|helpers.rs]] (imports)
- [[log-server/src/utils/mod.rs.md|mod.rs]] (imports)
- [[log-server/src/utils/terminal_ui.rs.md|colorize_level]] (function: calls) — *Returns colorized level string for console*

### 🔌 Consumers (Inbound)
- [[log-server/src/core/log_formatter.rs.md|format_log_message]] (function: belongs_to) — *Unified log message formatting - single-buffer allocation path used by both protocols*
- [[log-server/src/core/log_formatter.rs.md|test_format_log_message_basic]] (function: belongs_to)
- [[log-server/src/core/log_formatter.rs.md|test_format_log_message_with_color]] (function: belongs_to)
- [[log-server/src/core/log_formatter.rs.md|test_format_log_message_with_metadata]] (function: belongs_to)
- [[log-server/src/core/log_formatter.rs.md|test_truncation]] (function: belongs_to)
- [[log-server/src/facade/log_writer.rs.md|log_writer.rs]] (calls)
- [[log-server/src/facade/log_writer.rs.md|log_writer.rs]] (imports)
<!-- SYNC:END -->
