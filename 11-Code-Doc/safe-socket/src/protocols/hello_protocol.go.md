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
Automatically generated mirror for `safe-socket/src/protocols/hello_protocol.go`.

> **Essential Process**:
> Implements the Hello Protocol handshake and packet encapsulation logic, constructing and unmarshaling Cap'n Proto HelloMsg and PacketEnvelope frames.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/interfaces/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/hybrid_timeout.go.md|hybrid_timeout.go]] (imports)
- [[safe-socket/src/models/logger.go.md|logger.go]] (imports)
- [[safe-socket/src/models/socket_config.go.md|socket_config.go]] (imports)
- [[safe-socket/src/profiles/base_profile.go.md|BaseProfile.GetName]] (method: calls) — *GetName returns the unique identity name for this profile.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.DecapsulateSender]] (method: defines_method) — *without allocating a synthetic Cap'n Proto HelloMsg segment on the hot path.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Decapsulate]] (method: defines_method) — *Decapsulate unwraps a PacketEnvelope and returns the payload alongside a minimal HelloMsg.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Encapsulate]] (method: defines_method) — *Encapsulate wraps the user payload into a PacketEnvelope.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Initiate]] (method: defines_method) — *Initiate executes the handshake sequence or protocol logic (Client).*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.WaitInitiation]] (method: defines_method) — *WaitInitiation waits for a HelloMsg from the client and unmarshals it.*
- [[safe-socket/src/utils/machine_detector.go.md|GetMachineDetector]] (function: calls) — *GetMachineDetector returns the singleton MachineDetector instance.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.Hostname]] (method: calls) — *on every handshake, refreshing automatically alongside NIC interfaces.*
- [[safe-socket/src/utils/machine_detector.go.md|machine_detector.go]] (imports)
- [[safe-socket/src/utils/tls_resolver.go.md|tls_resolver.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/src/protocols/hello_protocol.go.md|BuildHelloMsgFromSender]] (function: belongs_to) — *BuildHelloMsgFromSender constructs a minimal Cap'n Proto HelloMsg populated with senderID.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.DecapsulateSender]] (method: belongs_to) — *without allocating a synthetic Cap'n Proto HelloMsg segment on the hot path.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Decapsulate]] (method: belongs_to) — *Decapsulate unwraps a PacketEnvelope and returns the payload alongside a minimal HelloMsg.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Encapsulate]] (method: belongs_to) — *Encapsulate wraps the user payload into a PacketEnvelope.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.Initiate]] (method: belongs_to) — *Initiate executes the handshake sequence or protocol logic (Client).*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol.WaitInitiation]] (method: belongs_to) — *WaitInitiation waits for a HelloMsg from the client and unmarshals it.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol]] (struct: belongs_to) — *HelloProtocol implements the "Initiate" logic.*
- [[safe-socket/src/protocols/hello_protocol.go.md|HelloProtocol]] (struct: defines_method) — *HelloProtocol implements the "Initiate" logic.*
- [[safe-socket/src/protocols/hello_protocol.go.md|NewHelloProtocol]] (function: belongs_to)
<!-- SYNC:END -->
