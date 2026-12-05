---
source: notif-server/src/core/controller_test.go
workspace: notif-server
type: code-mirror
status: auto-generated
last_sync: 2026-09-19 00:02:00.606595
microservice: notif-server
tags:
- '#service/notif-server'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: controller_test.go

## 📝 Description
Automatically generated mirror for `notif-server/src/core/controller_test.go`.

> **Essential Process**:
> Unit tests for NotifController implementation. Validates dynamic provider addition, removal, configuration updates, staged validation rollback on invalid mutations, concurrent update safety, deep-copy immutability, and template generation for all supported provider types.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/controller.go.md|Controller.AddProvider]] (method: calls)
- [[notif-server/src/core/controller.go.md|Controller.GetAlertingConfig]] (method: calls)
- [[notif-server/src/core/controller.go.md|Controller.RemoveProvider]] (method: calls)
- [[notif-server/src/core/controller.go.md|Controller.SendTestNotification]] (method: calls)
- [[notif-server/src/core/controller.go.md|Controller.SetAlertingConfig]] (method: calls)
- [[notif-server/src/core/controller.go.md|NewController]] (function: calls) — *NewController creates a new Controller instance.*
- [[notif-server/src/core/controller.go.md|controller.go]] (same_package)
- [[notif-server/src/core/notifier.go.md|NewNotifier]] (function: calls) — *NewNotifier creates a new instance of the notification service.*
<<<<<<< HEAD
- [[notif-server/src/core/notifier.go.md|Notifier.GetActiveNotifiers]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.Notify]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.RegisterSender]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.ReloadFromLiveConfig]] (method: calls)
- [[notif-server/src/core/notifier.go.md|Notifier.Stop]] (method: calls)
=======
- [[notif-server/src/core/notifier.go.md|Notifier.GetActiveNotifiers]] (method: calls) — *GetActiveNotifiers returns dynamic health and telemetry about all active notification senders.*
- [[notif-server/src/core/notifier.go.md|Notifier.Notify]] (method: calls) — *Notify sends a structured notification message.*
- [[notif-server/src/core/notifier.go.md|Notifier.RegisterSender]] (method: calls) — *RegisterSender registers a custom or programmatic notification sender with its dedicated worker.*
- [[notif-server/src/core/notifier.go.md|Notifier.ReloadFromLiveConfig]] (method: calls) — *preserving runtime-added providers and never polluting currentConf with unrelated service sections.*
- [[notif-server/src/core/notifier.go.md|Notifier.Stop]] (method: calls) — *It is fully idempotent and safe to call multiple times.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[notif-server/src/core/notifier.go.md|notifier.go]] (same_package)
- [[notif-server/src/core/notifier_test.go.md|findNotifierStatus]] (function: calls)
- [[notif-server/src/core/notifier_test.go.md|mockSender.getLastMsg]] (method: calls)
- [[notif-server/src/core/notifier_test.go.md|mockSender.isCalled]] (method: calls)
- [[notif-server/src/core/notifier_test.go.md|newIsolatedTestConfig]] (function: calls)
- [[notif-server/src/core/notifier_test.go.md|notifier_test.go]] (same_package)
- [[notif-server/src/core/test_logger_test.go.md|testNotifierLogger.Close]] (method: calls)
- [[notif-server/src/core/test_logger_test.go.md|testNotifierLogger.Error]] (method: calls)
- [[notif-server/src/core/test_logger_test.go.md|test_logger_test.go]] (same_package)
- [[notif-server/src/server/server.go.md|NewServer]] (function: calls) — *NewServer creates a new Notification Server.*

### 🔌 Consumers (Inbound)
- [[notif-server/src/core/controller_test.go.md|TestConcurrentControllerUpdatesPreserveAllProviders]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|TestControllerAddProviderDetectsChange]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|TestControllerDeepCopyImmutability]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|TestControllerProviderTemplates]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|TestControllerRemoveProvider]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|TestInitDefaultProvidersPreservedAcrossControllerUpdates]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|TestLiveConfigWithEcosystemSectionsDoesNotPolluteAlertingConfigOrBlockAddProvider]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|TestSendTestNotificationRoutesToActiveSenders]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|TestStagedReloadPreservesWorkingSenderOnInvalidUpdate]] (function: belongs_to)
- [[notif-server/src/core/controller_test.go.md|numProviders]] (constant: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
