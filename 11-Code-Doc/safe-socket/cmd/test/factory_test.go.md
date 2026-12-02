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
Automatically generated mirror for `safe-socket/cmd/test/factory_test.go`.

> **Essential Process**:
> Comprehensive end-to-end factory test suite validating TCP, UDP, TLS, and SHM socket initialization, handshake flows, and bidirectional transport I/O.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/cmd/test/identity_test.go.md|MockTransport.Close]] (method: calls)
- [[safe-socket/cmd/test/identity_test.go.md|MockTransport.LocalAddr]] (method: calls)
- [[safe-socket/cmd/test/identity_test.go.md|MockTransport.ReadMessage]] (method: calls)
- [[safe-socket/cmd/test/identity_test.go.md|MockTransport.Write]] (method: calls)
- [[safe-socket/cmd/test/identity_test.go.md|identity_test.go]] (same_package)
- [[safe-socket/safe_socket.go.md|CreateWithConfig]] (function: calls) — *Use this to set Deadlines or other advanced config options.*
- [[safe-socket/safe_socket.go.md|Create]] (function: calls) — *- autoConnect: if true, immediately calls Open() / Listen()*
- [[safe-socket/safe_socket.go.md|GetIdentity]] (function: calls) — *It traverses through Heartbeat, Handshake, or Envelope wrappers to find the HelloMsg.*
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (imports)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Accept]] (method: calls)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Listen]] (method: calls)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Open]] (method: calls) — *Backoff and reconnection orchestration are delegated to higher layers (e.g. conn_manager).*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Read]] (method: calls) — *Read reads from the transport into the provided buffer (io.Reader compliance).*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Receive]] (method: calls) — *It returns the data read and any error encountered.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Send]] (method: calls) — *Send writes the raw data to the transport.*
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (imports)
- [[safe-socket/src/factory/socket_factory_test.go.md|socket_factory_test.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout_test.go.md|hybrid_timeout_test.go]] (imports)
- [[safe-socket/src/protocols/hello_protocol.go.md|NewHelloProtocol]] (function: calls)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (imports)
- [[safe-socket/src/schemas/messages.capnp.go.md|HelloMsg.FromName]] (method: calls)

### 🔌 Consumers (Inbound)
- [[safe-socket/cmd/test/deadline_test.go.md|deadline_test.go]] (calls)
- [[safe-socket/cmd/test/deadline_test.go.md|deadline_test.go]] (same_package)
- [[safe-socket/cmd/test/factory_test.go.md|TestSHM_FullExchange]] (function: belongs_to) — *TestSHM_FullExchange Verifies server/client exchange via SHM*
- [[safe-socket/cmd/test/factory_test.go.md|TestSHM_HelloIdentityAndReconnect]] (function: belongs_to) — *(distinct from file path) and allows subsequent client reconnections after close.*
- [[safe-socket/cmd/test/factory_test.go.md|TestTCP_Hello]] (function: belongs_to) — *TestTCP_Hello Verifies TCP with Hello Protocol Handshake*
- [[safe-socket/cmd/test/factory_test.go.md|TestTCP_Raw]] (function: belongs_to) — *TestTCP_Raw Verifies basic TCP send/receive using the Factory*
- [[safe-socket/cmd/test/factory_test.go.md|TestTCP_Raw_Write_Method]] (function: belongs_to) — *TestTCP_Raw_Write_Method Verifies the new Write() method (Send alias)*
- [[safe-socket/cmd/test/factory_test.go.md|TestTLS_Hello]] (function: belongs_to) — *TestTLS_Hello Verifies TCP with TLS and Hello Protocol*
- [[safe-socket/cmd/test/factory_test.go.md|TestUDP_Hello]] (function: belongs_to) — *TestUDP_Hello Verifies UDP with Hello Protocol + Stateless Envelope*
- [[safe-socket/cmd/test/factory_test.go.md|TestUDP_LargePacketAndMultiPacketSession]] (function: belongs_to) — *without truncation and demultiplexes multi-packet Reliable UDP conversations.*
- [[safe-socket/cmd/test/factory_test.go.md|TestUDP_Raw]] (function: belongs_to) — *TestUDP_Raw Verifies basic UDP send/receive using the Factory*
- [[safe-socket/cmd/test/factory_test.go.md|TestUDP_Reliable]] (function: belongs_to) — *TestUDP_Reliable Verifies UDP with Reliability Layer (ACKs/Retries)*
- [[safe-socket/cmd/test/factory_test.go.md|freeTCPAddr]] (function: belongs_to)
- [[safe-socket/cmd/test/factory_test.go.md|freeUDPAddr]] (function: belongs_to)
- [[safe-socket/cmd/test/factory_test.go.md|generateSelfSignedCert]] (function: belongs_to)
- [[safe-socket/cmd/test/heartbeat_audit_test.go.md|heartbeat_audit_test.go]] (calls)
- [[safe-socket/cmd/test/heartbeat_audit_test.go.md|heartbeat_audit_test.go]] (same_package)
- [[safe-socket/cmd/test/scenario_test.go.md|scenario_test.go]] (calls)
- [[safe-socket/cmd/test/scenario_test.go.md|scenario_test.go]] (same_package)
- [[safe-socket/cmd/test/stress_test.go.md|stress_test.go]] (calls)
- [[safe-socket/cmd/test/stress_test.go.md|stress_test.go]] (same_package)
<!-- SYNC:END -->
