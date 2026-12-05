---
microservice: notif-server
type: note
status: active
tags:
- '#service/notif-server'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `notif-server/src/core/controller.go`.

> **Essential Process**:
> Provides unified management, status reporting, and transactional alerting configuration updates for notif-server. Decouples external control planes (REST, gRPC, Tele-Remote) from the internal Notifier engine. Failure Policy: Rollback + ERROR on invalid provider mutations so existing working providers are never destroyed by bad configuration updates.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/controller.go.md|Controller.AddProvider]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.GetAlertingConfig]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.GetStatus]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.GetSupportedTypes]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.ListNotifiers]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.ReloadConfig]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.RemoveProvider]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.SendTestNotificationToTag]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.SendTestNotification]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.SetAlertingConfig]] (method: defines_method)
- [[notif-server/src/core/controller.go.md|Controller.updateConfigAtomic]] (method: defines_method)
- [[notif-server/src/core/notifier.go.md|Notifier.GetActiveNotifiers]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.GetDroppedIngestionCount]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.GetIngestionQueueDepth]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.GetVersion]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.Notify]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.Reload]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.applyReloadLocked]] (method: calls)
- [[notif-server/src/core/notifier.go.md|notifier.go]] (same_package)
- [[notif-server/src/core/notifier_test.go.md|mockSender.GetLogLevel]] (method: calls)
- [[notif-server/src/core/notifier_test.go.md|notifier_test.go]] (same_package)
- [[notif-server/src/core/test_logger_test.go.md|testNotifierLogger.Error]] (method: calls)
- [[notif-server/src/core/test_logger_test.go.md|test_logger_test.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[notif-server/cmd/notif-server/main.go.md|main.go]] (calls)
- [[notif-server/cmd/notif-server/main.go.md|main.go]] (imports)
- [[notif-server/cmd/test/integration_test.go.md|integration_test.go]] (calls)
- [[notif-server/cmd/test/integration_test.go.md|integration_test.go]] (imports)
- [[notif-server/src/core/controller.go.md|Controller.AddProvider]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.GetAlertingConfig]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.GetStatus]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.GetSupportedTypes]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.ListNotifiers]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.ReloadConfig]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.RemoveProvider]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.SendTestNotificationToTag]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.SendTestNotification]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.SetAlertingConfig]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller.updateConfigAtomic]] (method: belongs_to)
- [[notif-server/src/core/controller.go.md|Controller]] (struct: belongs_to) — *Ensure Controller implements interfaces.NotifController.*
- [[notif-server/src/core/controller.go.md|Controller]] (struct: defines_method) — *Ensure Controller implements interfaces.NotifController.*
- [[notif-server/src/core/controller.go.md|NewController]] (function: belongs_to) — *NewController creates a new Controller instance.*
- [[notif-server/src/core/controller.go.md|NotifController]] (interface: belongs_to) — *Ensure Controller implements interfaces.NotifController.*
- [[notif-server/src/core/controller.go.md|NotifierInfo]] (struct: belongs_to) — *ListNotifiers returns the list of configured notifiers with live health telemetry.*
- [[notif-server/src/core/controller.go.md|cloneConfig]] (function: belongs_to)
- [[notif-server/src/core/controller.go.md|cloneSectionMap]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|controller_test.go]] (calls)
- [[notif-server/src/core/controller_test.go.md|controller_test.go]] (same_package)
- [[notif-server/src/core/notifier.go.md|notifier.go]] (calls)
- [[notif-server/src/core/notifier.go.md|notifier.go]] (same_package)
- [[notif-server/src/core/notifier_test.go.md|notifier_test.go]] (calls)
- [[notif-server/src/core/notifier_test.go.md|notifier_test.go]] (same_package)
- [[notif-server/src/grpc_control/service.go.md|service.go]] (imports)
- [[notif-server/src/rest/contracts.go.md|contracts.go]] (imports)
- [[notif-server/src/rest/rest_handler.go.md|rest_handler.go]] (imports)
- [[notif-server/src/rest/rest_handler_test.go.md|rest_handler_test.go]] (imports)
- [[notif-server/src/server/connection.go.md|connection.go]] (imports)
- [[notif-server/src/server/server.go.md|server.go]] (imports)
- [[notif-server/src/server/server_test.go.md|server_test.go]] (imports)
- [[notif-server/src/server/timeout_test.go.md|timeout_test.go]] (imports)
- [[notif-server/src/telegram/manager.go.md|manager.go]] (imports)
- [[notif-server/src/telegram/manager_test.go.md|manager_test.go]] (imports)
<!-- SYNC:END -->
