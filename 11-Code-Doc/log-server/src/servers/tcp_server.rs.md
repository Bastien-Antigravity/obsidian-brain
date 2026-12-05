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
Automatically generated mirror for `log-server/src/servers/tcp_server.rs`.

> **Essential Process**:
<<<<<<< HEAD
> ! High-throughput TCP server handling SafeSocket-framed Cap'n Proto log streams ! from universal-logger instances across the microservice ecosystem. ! ! DATA FLOW: ! 1. TCP Stream -> SafeSocket framing -> Cap'n Proto deserialization ! 2. LogEntry -> LogPacket -> writer_tx (sequenced authoritatively in LogWriter) ! ! KEY PARAMETERS: ! - host / port: Socket bind address (default 0.0.0.0:9020). ! - writer_tx: Channel to single-authority FIFO async file writer task. use crate::models::log_packet::LogPacket; use std::sync::Arc; use std::time::Instant; use tokio::net::{TcpListener, TcpStream}; use tokio::sync::{mpsc, Semaphore}; use tokio::task::JoinSet; use tokio::time::{timeout, Duration}; use crate::config::Config; use crate::protocols::handlers::{handle_tcp_message, identify_client_from_handshake}; use crate::line_str; use crate::transport::safe_socket::SafeSocket; use crate::utils::terminal_ui::print_internal_log; struct AbortOnDrop(tokio::task::JoinHandle<()>); impl Drop for AbortOnDrop { fn drop(&mut self) { self.0.abort(); } } / TCP server for Cap'n Proto log messages pub struct TcpServer { config: Config, }
=======
> ! High-throughput TCP server handling SafeSocket-framed Cap'n Proto log streams ! from universal-logger instances across the microservice ecosystem. ! ! DATA FLOW: ! 1. TCP Stream -> SafeSocket framing -> Cap'n Proto deserialization ! 2. LogEntry -> LogPacket -> writer_tx (sequenced authoritatively in LogWriter) ! ! KEY PARAMETERS: ! - host / port: Socket bind address (default 0.0.0.0:9020). ! - writer_tx: Channel to single-authority FIFO async file writer task. use crate::models::log_packet::LogPacket; use std::time::Instant; use tokio::net::{TcpListener, TcpStream}; use tokio::sync::mpsc; use tokio::task::JoinSet; use tokio::time::{timeout, Duration}; use crate::config::config::Config; use crate::core::protocol_handlers::{handle_tcp_message, identify_client_from_handshake}; use crate::line_str; use crate::transport::safe_socket::SafeSocket; use crate::utils::terminal_ui::print_internal_log; struct AbortOnDrop(tokio::task::JoinHandle<()>); impl Drop for AbortOnDrop { fn drop(&mut self) { self.0.abort(); } } / TCP server for Cap'n Proto log messages pub struct TcpServer { config: Config, }
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[log-server/src/config/config.rs.md|Config]] (struct: calls)
- [[log-server/src/config/config.rs.md|config.rs]] (imports)
- [[log-server/src/core/mod.rs.md|mod.rs]] (imports)
<<<<<<< HEAD
- [[log-server/src/core/protocol_handlers.rs.md|handle_tcp_message]] (function: calls)
- [[log-server/src/core/protocol_handlers.rs.md|identify_client_from_handshake]] (function: calls)
=======
- [[log-server/src/core/protocol_handlers.rs.md|handle_tcp_message]] (function: calls) — *Handle incoming TCP client message without intermediate Vec<u8> copy*
- [[log-server/src/core/protocol_handlers.rs.md|identify_client_from_handshake]] (function: calls) — *Identify client from SafeSocket Hello handshake (Unpacked Cap'n Proto `HelloMsg`)*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[log-server/src/core/protocol_handlers.rs.md|protocol_handlers.rs]] (imports)
- [[log-server/src/models/log_packet.rs.md|LogPacket]] (struct: calls) — *A packet containing a sequence number and the log entry*
- [[log-server/src/models/log_packet.rs.md|log_packet.rs]] (imports)
- [[log-server/src/models/mod.rs.md|mod.rs]] (imports)
- [[log-server/src/protocols/capnp/logger_msg.rs.md|Reader<'_,>.clone]] (method: calls)
- [[log-server/src/servers/tcp_server.rs.md|AbortOnDrop.drop]] (method: defines_method)
<<<<<<< HEAD
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.handle_tcp_connection]] (method: defines_method)
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.name]] (method: defines_method)
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.new]] (method: defines_method)
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.run]] (method: defines_method) — *Detect containerized execution from DOCKER_ENV or CONTAINER env markers*
=======
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.handle_tcp_connection]] (method: defines_method) — *Handle individual TCP connection*
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.name]] (method: defines_method) — *Get server name*
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.new]] (method: defines_method) — *Create new TCP server*
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.run]] (method: defines_method) — *aborting or dropping `run()` cleanly aborts active client loops and releases all `writer_tx` handles.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[log-server/src/transport/mod.rs.md|mod.rs]] (imports)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocket.split]] (method: calls) — *Split into its component halves*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketReader.receive_data]] (method: calls) — *frame header (`Err(UnexpectedEof)`).*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter.send_heartbeat]] (method: calls) — *Send a 0-length heartbeat frame*
- [[log-server/src/transport/safe_socket.rs.md|safe_socket.rs]] (imports)
- [[log-server/src/utils/mod.rs.md|mod.rs]] (imports)
- [[log-server/src/utils/terminal_ui.rs.md|print_internal_log]] (function: calls) — *Formats and prints an internal server log message (visual alignment only)*
- [[log-server/src/utils/terminal_ui.rs.md|terminal_ui.rs]] (imports)

### 🔌 Consumers (Inbound)
- [[log-server/src/core/reorder_test.rs.md|reorder_test.rs]] (calls)
- [[log-server/src/core/ring_buffer.rs.md|ring_buffer.rs]] (calls)
- [[log-server/src/facade/log_server.rs.md|log_server.rs]] (calls)
- [[log-server/src/facade/log_server.rs.md|log_server.rs]] (imports)
- [[log-server/src/servers/tcp_server.rs.md|AbortOnDrop.drop]] (method: belongs_to)
- [[log-server/src/servers/tcp_server.rs.md|AbortOnDrop]] (struct: belongs_to)
- [[log-server/src/servers/tcp_server.rs.md|AbortOnDrop]] (struct: defines_method)
<<<<<<< HEAD
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.handle_tcp_connection]] (method: belongs_to)
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.name]] (method: belongs_to)
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.new]] (method: belongs_to)
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.run]] (method: belongs_to) — *Detect containerized execution from DOCKER_ENV or CONTAINER env markers*
=======
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.handle_tcp_connection]] (method: belongs_to) — *Handle individual TCP connection*
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.name]] (method: belongs_to) — *Get server name*
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.new]] (method: belongs_to) — *Create new TCP server*
- [[log-server/src/servers/tcp_server.rs.md|TcpServer.run]] (method: belongs_to) — *aborting or dropping `run()` cleanly aborts active client loops and releases all `writer_tx` handles.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[log-server/src/servers/tcp_server.rs.md|TcpServer]] (struct: belongs_to) — *TCP server for Cap'n Proto log messages*
- [[log-server/src/servers/tcp_server.rs.md|TcpServer]] (struct: defines_method) — *TCP server for Cap'n Proto log messages*
- [[log-server/src/transport/safe_socket.rs.md|safe_socket.rs]] (calls)
<!-- SYNC:END -->
