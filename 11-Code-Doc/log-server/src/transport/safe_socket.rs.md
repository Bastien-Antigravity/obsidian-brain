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
Automatically generated mirror for `log-server/src/transport/safe_socket.rs`.

> **Essential Process**:
> ! Safe TCP socket wrapper with 4-byte big-endian length prefix framing, ! zero-length heartbeat packet filtering, and split read/write halves. ! ! DATA FLOW: ! 1. TcpStream -> SafeSocket::new() -> (SafeSocketReader, SafeSocketWriter) ! 2. SafeSocketReader::receive() -> Discards heartbeats -> Returns payload bytes ! ! KEY PARAMETERS: ! - MAX_MESSAGE_SIZE: 10MB guard against unbounded allocation attacks. ! - 4-byte big-endian integer length framing header. cli:allow-print use bytes::BytesMut; use tokio::io::{self, AsyncReadExt, AsyncWriteExt, ReadHalf, WriteHalf}; use tokio::net::tcp::{OwnedReadHalf, OwnedWriteHalf}; use tokio::net::TcpStream; use tokio_rustls::server::TlsStream; enum StreamReader { Plain(OwnedReadHalf), Tls(ReadHalf<TlsStream<TcpStream>>), } impl StreamReader { async fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> { match self { StreamReader::Plain(r) => r.read(buf).await, StreamReader::Tls(r) => r.read(buf).await, } } async fn read_exact(&mut self, buf: &mut [u8]) -> io::Result<usize> { match self { StreamReader::Plain(r) => r.read_exact(buf).await, StreamReader::Tls(r) => r.read_exact(buf).await, } } } enum StreamWriter { Plain(OwnedWriteHalf), Tls(WriteHalf<TlsStream<TcpStream>>), } impl StreamWriter { async fn write_all(&mut self, buf: &[u8]) -> io::Result<()> { match self { StreamWriter::Plain(w) => w.write_all(buf).await, StreamWriter::Tls(w) => w.write_all(buf).await, } } async fn flush(&mut self) -> io::Result<()> { match self { StreamWriter::Plain(w) => w.flush().await, StreamWriter::Tls(w) => w.flush().await, } } async fn shutdown(&mut self) -> io::Result<()> { match self { StreamWriter::Plain(w) => w.shutdown().await, StreamWriter::Tls(w) => w.shutdown().await, } } } / Reader half of a safe socket pub struct SafeSocketReader { reader: StreamReader, } / Maximum allowed message size (10MB) to prevent OOM attacks. const MAX_MESSAGE_SIZE: usize = 10 * 1024 * 1024; / Writer half of a safe socket pub struct SafeSocketWriter { writer: StreamWriter, } / Safe TCP socket with message framing pub struct SafeSocket { pub reader: SafeSocketReader, pub writer: SafeSocketWriter, }

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[log-server/src/core/transactional_writer.rs.md|TransactionalFileWriter.flush]] (method: calls) — *Flush the active file to disk, optionally executing hardware durability commit (fsync/fdatasync).*
- [[log-server/src/servers/tcp_server.rs.md|AbortOnDrop.drop]] (method: calls)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocket.new]] (method: defines_method) — *Read exactly slen bytes directly into preallocated buffer without intermediate stack copying*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocket.split]] (method: defines_method)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketReader.receive_data]] (method: defines_method)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter.send_data]] (method: defines_method)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter.send_heartbeat]] (method: defines_method)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter.shutdown]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[log-server/src/core/log_formatter.rs.md|log_formatter.rs]] (calls)
- [[log-server/src/core/reorder_test.rs.md|reorder_test.rs]] (calls)
- [[log-server/src/servers/tcp_server.rs.md|tcp_server.rs]] (calls)
- [[log-server/src/servers/tcp_server.rs.md|tcp_server.rs]] (imports)
- [[log-server/src/transport/safe_socket.rs.md|MAX_MESSAGE_SIZE]] (constant: belongs_to) — *Maximum allowed message size (10MB) to prevent OOM attacks.*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocket.new]] (method: belongs_to) — *Read exactly slen bytes directly into preallocated buffer without intermediate stack copying*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocket.split]] (method: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketReader.receive_data]] (method: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketReader]] (struct: belongs_to) — *Reader half of a safe socket*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketReader]] (struct: defines_method) — *Reader half of a safe socket*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter.send_data]] (method: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter.send_heartbeat]] (method: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter.shutdown]] (method: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter]] (struct: belongs_to) — *Writer half of a safe socket*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocketWriter]] (struct: defines_method) — *Writer half of a safe socket*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocket]] (struct: belongs_to) — *Reader half of a safe socket*
- [[log-server/src/transport/safe_socket.rs.md|SafeSocket]] (struct: defines_method) — *Reader half of a safe socket*
- [[log-server/src/transport/safe_socket.rs.md|test_heartbeat_skip]] (function: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|test_outgoing_oversized_message_rejected]] (function: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|test_oversized_message_rejected]] (function: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|test_truncated_header_returns_unexpected_eof_error]] (function: belongs_to)
- [[log-server/src/transport/safe_socket.rs.md|test_unexpected_eof_mid_message]] (function: belongs_to)
<!-- SYNC:END -->
