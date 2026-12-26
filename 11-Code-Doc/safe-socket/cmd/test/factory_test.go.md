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
- [[safe-socket/safe_socket.go.md|GetIdentity]] (function: calls) — *It traverses through Heartbeat, Handshake, or Envelope wrappers to find the HelloMsg.*
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (imports)
- [[safe-socket/src/facade/heartbeat_connection.go.md|heartbeat_connection.go]] (imports)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Accept]] (method: calls)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Listen]] (method: calls)
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Open]] (method: calls) — *tears down any late connection before returning.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Receive]] (method: calls) — *It returns the data read and any error encountered.*
- [[safe-socket/src/facade/socket_client.go.md|SocketClient.Send]] (method: calls) — *Send writes the raw data to the transport.*
- [[safe-socket/src/facade/socket_client.go.md|socket_client.go]] (imports)
- [[safe-socket/src/facade/socket_server.go.md|socket_server.go]] (imports)
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Close]] (method: calls) — *Close closes the underlying transport and atomically emits a disconnect event once if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.ReadMessage]] (method: calls) — *ReadMessage reads a complete frame from the underlying transport and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Read]] (method: calls) — *Read proxies stream reads and atomically records inbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|TelemetryConnection.Write]] (method: calls) — *Write proxies data to the underlying transport and atomically records outbound metrics if enabled.*
- [[safe-socket/src/facade/telemetry_wrapper.go.md|telemetry_wrapper.go]] (imports)
- [[safe-socket/src/facade/telemetry_wrapper_test.go.md|mockTransportConn.LocalAddr]] (method: calls)
- [[safe-socket/src/facade/telemetry_wrapper_test.go.md|telemetry_wrapper_test.go]] (imports)
- [[safe-socket/src/factory/socket_factory.go.md|CreateWithConfig]] (function: calls) — *- autoConnect: if true, automatically calls Open() / Listen()*
- [[safe-socket/src/factory/socket_factory.go.md|Create]] (function: calls) — *An interfaces.Socket which can be used to Send/Receive (Client) or Accept (Server).*
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (imports)
- [[safe-socket/src/factory/socket_factory_test.go.md|socket_factory_test.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/protocols/hello_protocol.go.md|NewHelloProtocol]] (function: calls)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)

### 🔌 Consumers (Inbound)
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
