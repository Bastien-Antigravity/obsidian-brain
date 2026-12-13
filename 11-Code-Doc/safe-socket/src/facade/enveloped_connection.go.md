---
microservice: safe-socket
type: note
status: active
tags:
- '#service/safe-socket'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `safe-socket/src/facade/enveloped_connection.go`.

> **Essential Process**:
> Wraps UDP transport connections to enforce stateless packet encapsulation and decapsulation via Cap'n Proto PacketEnvelope frames without persistent sessions.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.Close]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.GetLastIdentity]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.LocalAddr]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.ReadMessage]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.Read]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.RemoteAddr]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.SetDeadline]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.SetIdleTimeout]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.SetReadDeadline]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.SetWriteDeadline]] (method: defines_method)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.Write]] (method: defines_method)
- [[safe-socket/src/interfaces/transport.go.md|transport.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout_test.go.md|hybrid_timeout_test.go]] (imports)
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Decapsulate]] (method: calls) — *without allocating a synthetic Cap'n Proto HelloMsg segment on the hot path.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Encapsulate]] (method: calls) — *Encapsulate wraps the user payload into a PacketEnvelope.*
- [[safe-socket/src/protocols/hello_protocol.go.md|NewHelloProtocol]] (function: calls)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (imports)
- [[safe-socket/src/schemas/messages.capnp.go.md|messages.capnp.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (calls)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.Close]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.GetLastIdentity]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.LocalAddr]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.ReadMessage]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.Read]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.RemoteAddr]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.SetDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.SetIdleTimeout]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.SetReadDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.SetWriteDeadline]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection.Write]] (method: belongs_to)
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection]] (struct: belongs_to) — *- Decapsulate incoming data (Read Wrapped HelloMsg -> Payload)*
- [[safe-socket/src/facade/enveloped_connection.go.md|EnvelopedConnection]] (struct: defines_method) — *- Decapsulate incoming data (Read Wrapped HelloMsg -> Payload)*
- [[safe-socket/src/facade/enveloped_connection.go.md|NewEnvelopedConnection]] (function: belongs_to)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (calls)
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (same_package)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (calls)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (same_package)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetry_wrapper.go]] (calls)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetry_wrapper.go]] (same_package)
<!-- SYNC:END -->
