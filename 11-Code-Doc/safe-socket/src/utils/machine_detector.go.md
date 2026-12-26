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
Automatically generated mirror for `safe-socket/src/utils/machine_detector.go`.

> **Essential Process**:
> Detects whether an IP address or hostname belongs to the local host machine, enabling automatic optimization from network TCP to shared memory transport.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.Hostname]] (method: defines_method) — *on every handshake, refreshing automatically alongside NIC interfaces.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.IsLocalAddress]] (method: defines_method) — *IsLocalAddress checks if an address ("IP:Port", "host:Port", or "IP") belongs to the local machine.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.refresh]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (imports)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (calls)
- [[safe-socket/src/factory/socket_factory.go.md|socket_factory.go]] (imports)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (calls)
- [[safe-socket/src/protocols/hello_protocol.go.md|hello_protocol.go]] (imports)
- [[safe-socket/src/utils/machine_detector.go.md|GetMachineDetector]] (function: belongs_to) — *GetMachineDetector returns the singleton MachineDetector instance.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.Hostname]] (method: belongs_to) — *on every handshake, refreshing automatically alongside NIC interfaces.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.IsLocalAddress]] (method: belongs_to) — *IsLocalAddress checks if an address ("IP:Port", "host:Port", or "IP") belongs to the local machine.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector.refresh]] (method: belongs_to)
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector]] (struct: belongs_to) — *or requires cross-machine communication.*
- [[safe-socket/src/utils/machine_detector.go.md|MachineDetector]] (struct: defines_method) — *or requires cross-machine communication.*
<!-- SYNC:END -->
