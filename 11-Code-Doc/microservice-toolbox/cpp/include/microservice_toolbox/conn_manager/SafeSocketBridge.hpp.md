---
source: microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-16T06:50:16.873702+00:00
---

# Mirror: SafeSocketBridge.hpp

## 📝 Description
Automatically generated mirror for `microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp`.

> **Essential Process**:
> Dynamic dlopen/dlsym FFI bridge to libsafesocket for C++17 conn_manager. Eliminates cross-repo relative header coupling and supports SafeSocket_CreateWithTLS.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|DeliveryUnknownError.DeliveryUnknownError]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|DeliveryUnknownError.bytes_written]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.Close]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.CreateClient]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.EnsureLoaded]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.GetLastError]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.Instance]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.NormalizeTransportProfile]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.Receive]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.SafeSocketBridgeLoader]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.SendWithOutcome]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.Send]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.SetTelemetryEnabled]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.SafeSocketHandle]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.close]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.is_open]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.receive]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.send]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.send_with_outcome]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConf.hpp]] (calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.hpp]] (calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.hpp]] (same_package)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|BufferGuard]] (struct: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|DeliveryUnknownError.DeliveryUnknownError]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|DeliveryUnknownError.bytes_written]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|DeliveryUnknownError]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|DeliveryUnknownError]] (class: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|MICROSERVICE_TOOLBOX_CONN_MANAGER_SAFESOCKET_BRIDGE_HPP]] (macro: belongs_to) — *ifndef MICROSERVICE_TOOLBOX_CONN_MANAGER_SAFESOCKET_BRIDGE_HPP*
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.Close]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.CreateClient]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.EnsureLoaded]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.GetLastError]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.Instance]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.NormalizeTransportProfile]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.Receive]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.SafeSocketBridgeLoader]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.SendWithOutcome]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.Send]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.SetTelemetryEnabled]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader]] (class: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketDialConfig]] (struct: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.SafeSocketHandle]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.close]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.is_open]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.receive]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.send]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.send_with_outcome]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle]] (class: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|WriteOutcome]] (struct: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/notification/NotificationClient.hpp.md|NotificationClient.hpp]] (calls)
- [[microservice-toolbox/go/pkg/conn_manager/connection.go.md|connection.go]] (calls)
- [[microservice-toolbox/go/pkg/teleremote/client.go.md|client.go]] (calls)
- [[microservice-toolbox/go/pkg/wiretap/wiretap.go.md|wiretap.go]] (calls)
- [[microservice-toolbox/rust/src/conn_manager/safesock_ffi.rs.md|safesock_ffi.rs]] (calls)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
