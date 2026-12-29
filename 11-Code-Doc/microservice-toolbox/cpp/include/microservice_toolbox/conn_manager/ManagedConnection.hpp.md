---
microservice: microservice-toolbox
type: note
status: active
tags:
- '#service/microservice-toolbox'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp`.

> **Essential Process**:
> Resilient SafeSocket-backed ManagedConnection for C++17 with full-duplex send/receive concurrency, non-blocking Close() interruption, AppConfig TLS propagation, and WireTap per-connection SAFESOCKET telemetry.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.GetCapabilityString]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.GetListenAddr]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.GetLocalTLSConfig]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.GetLocal]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.GetProfile]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.GetPublicIP]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.GetServiceName]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.Sync]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.Close]] (method: defines_method) — *Immediately closes the active socket handle and interrupts any pending reconnect wait.*
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.CurrentEndpoint]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.DialEndpoint]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.DialOnce]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.EmitIoTelemetry]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.EmitLifecycleTelemetry]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.EnsureConnected]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.GetEndpointPtr]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.GetEndpoint]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.InstallSocket]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.InvalidateSocket]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.IsConnected]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.LoadSocket]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.ManagedConnection]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.Receive]] (method: defines_method) — *the original read error without silently replaying Receive(); the next call reconnects.*
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.ReconnectWithLimit]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.Reconnect]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.Send]] (method: defines_method) — *Send data concurrently with Receive() without blocking Close().*
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.StartBackgroundConnect]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.TriggerBackgroundReconnect]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.UpdateEndpoint]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.UseBackgroundReconnect]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.WireTapFraming]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.WireTapTarget]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager.ConnectBlocking]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager.ConnectCapability]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager.ConnectNonBlocking]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager.Connect]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/NetworkManager.hpp.md|NetworkManager.EffectiveReconnectMode]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/NetworkManager.hpp.md|NetworkManager.GetNextDelay]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/NetworkManager.hpp.md|NetworkManager.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/NetworkManager.hpp.md|NetworkManager.hpp]] (same_package)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|DeliveryUnknownError.bytes_written]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridge.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridge.hpp]] (same_package)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketBridgeLoader.CreateClient]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.close]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.receive]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/SafeSocketBridge.hpp.md|SafeSocketHandle.send]] (method: calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/wiretap/WireTap.hpp.md|WireTap.hpp]] (imports)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|MICROSERVICE_TOOLBOX_CONN_MANAGER_MANAGED_CONNECTION_HPP]] (macro: belongs_to) — *ifndef MICROSERVICE_TOOLBOX_CONN_MANAGER_MANAGED_CONNECTION_HPP*
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.Close]] (method: belongs_to) — *Immediately closes the active socket handle and interrupts any pending reconnect wait.*
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.CurrentEndpoint]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.DialEndpoint]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.DialOnce]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.EmitIoTelemetry]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.EmitLifecycleTelemetry]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.EnsureConnected]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.GetEndpointPtr]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.GetEndpoint]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.InstallSocket]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.InvalidateSocket]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.IsConnected]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.LoadSocket]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.ManagedConnection]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.Receive]] (method: belongs_to) — *the original read error without silently replaying Receive(); the next call reconnects.*
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.ReconnectWithLimit]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.Reconnect]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.Send]] (method: belongs_to) — *Send data concurrently with Receive() without blocking Close().*
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.StartBackgroundConnect]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.TriggerBackgroundReconnect]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.UpdateEndpoint]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.UseBackgroundReconnect]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.WireTapFraming]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection.WireTapTarget]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|ManagedConnection]] (class: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager.ConnectBlocking]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager.ConnectCapability]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager.ConnectNonBlocking]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager.Connect]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/ManagedConnection.hpp.md|NetworkManager]] (class: defines_method)
<!-- SYNC:END -->
