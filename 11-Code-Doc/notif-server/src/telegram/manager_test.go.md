---
source: notif-server/src/telegram/manager_test.go
workspace: notif-server
type: code-mirror
status: auto-generated
<<<<<<< HEAD
last_sync: 2026-12-02T18:15:10.408308
=======
last_sync: 2026-11-29T15:48:57.321067
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
---

# Mirror: manager_test.go

## 📝 Description
Automatically generated mirror for `notif-server/src/telegram/manager_test.go`.

> **Essential Process**:
> Unit tests for Tele-Remote MenuManager in notif-server. Verifies deterministic section/key sorting and deny-by-default secret masking in generated Telegram button labels.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/controller.go.md|controller.go]] (imports)
- [[notif-server/src/sanitizer/sanitizer.go.md|sanitizer.go]] (imports)
<<<<<<< HEAD
- [[notif-server/src/telegram/manager.go.md|MenuManager.BuildActions]] (method: calls)
- [[notif-server/src/telegram/manager.go.md|NewMenuManager]] (function: calls)
=======
- [[notif-server/src/telegram/manager.go.md|MenuManager.BuildActions]] (method: calls) — *BuildActions constructs the deterministic, secret-masked action tree for Tele-Remote.*
- [[notif-server/src/telegram/manager.go.md|NewMenuManager]] (function: calls) — *NewMenuManager creates a new MenuManager.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[notif-server/src/telegram/manager.go.md|manager.go]] (same_package)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.AddProvider]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetAlertingConfig]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetStatus]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetSupportedTypes]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.ListNotifiers]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.ReloadConfig]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.RemoveProvider]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.SendTestNotificationToTag]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.SendTestNotification]] (method: defines_method)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.SetAlertingConfig]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[notif-server/cmd/notif-server/main.go.md|main.go]] (imports)
- [[notif-server/src/telegram/manager.go.md|manager.go]] (calls)
- [[notif-server/src/telegram/manager.go.md|manager.go]] (same_package)
- [[notif-server/src/telegram/manager_test.go.md|TestMenuManager_BuildActionsDeterministicAndMasksSecrets]] (function: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.AddProvider]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetAlertingConfig]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetStatus]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetSupportedTypes]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.ListNotifiers]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.ReloadConfig]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.RemoveProvider]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.SendTestNotificationToTag]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.SendTestNotification]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.SetAlertingConfig]] (method: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController]] (struct: belongs_to)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController]] (struct: defines_method)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
