---
source: safe-socket/src/protocols/hello_protocol_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T18:18:09.475332+00:00
---

# Mirror: hello_protocol_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/src/protocols/hello_protocol_test.go`.

> **Essential Process**:
> Unit tests verifying Cap'n Proto HelloProtocol Initiate/WaitInitiation handshake metadata (ServiceAddress, cached MachineDetector hostname) and PacketEnvelope Encapsulate/DecapsulateSender hot-path behavior.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|NewTcpHelloClientProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|NewUdpHelloProfile]] (function: calls)
- [[safe-socket/src/profiles/base_profile.go.md|base_profile.go]] (imports)
- [[safe-socket/src/profiles/profile_test.go.md|profile_test.go]] (imports)
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.DecapsulateSender]] (method: calls) — *without allocating a synthetic Cap'n Proto HelloMsg segment on the hot path.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Decapsulate]] (method: calls) — *Decapsulate unwraps a PacketEnvelope and returns the payload alongside a minimal HelloMsg.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Encapsulate]] (method: calls) — *Encapsulate wraps the user payload into a PacketEnvelope.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Initiate]] (method: calls) — *Initiate executes the handshake sequence or protocol logic (Client).*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.WaitInitiation]] (method: calls) — *WaitInitiation waits for a HelloMsg from the client and unmarshals it.*
- [[safe-socket/src/protocols/hello_protocol.go.md|NewHelloProtocol]] (function: calls)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (same_package)
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (imports)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|NewFramedTCPSocket]] (function: calls) — *NewFramedTCPSocket wraps conn with a fresh bufio.Reader and applies idle timeout.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (imports)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (imports)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (imports)
- [[safe-socket/src/utils/machine_detector.go.md|GetMachineDetector]] (function: calls) — *GetMachineDetector returns the singleton MachineDetector instance.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.Hostname]] (method: calls) — *on every handshake, refreshing automatically alongside NIC interfaces.*
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/protocols/hello_protocol_test.go.md|TestHelloProtocol_InitiateAndWaitInitiation]] (function: belongs_to)
- [[safe-socket/src/protocols/hello_protocol_test.go.md|TestHelloProtocol_PacketEnvelopeRoundTrip]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
