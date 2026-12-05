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
Automatically generated mirror for `notif-server/src/telegram/manager.go`.

> **Essential Process**:
> Orchestrates deterministic, secret-masked interactive Telegram menus and telemetry streaming for notif-server via Tele-Remote. Allows operators to trigger test alerts, reload senders, and configure alerting providers remotely without exposing plaintext secrets in Telegram buttons.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/controller.go.md|controller.go]] (imports)
- [[notif-server/src/sanitizer/sanitizer.go.md|IsPublicField]] (function: calls) — *Uses a deny-by-default allowlist: any unknown field, ENC(...) value, or embedded secret URL returns false.*
- [[notif-server/src/sanitizer/sanitizer.go.md|sanitizer.go]] (imports)
<<<<<<< HEAD
- [[notif-server/src/telegram/manager.go.md|MenuManager.BuildActions]] (method: defines_method)
- [[notif-server/src/telegram/manager.go.md|MenuManager.RebuildMenu]] (method: defines_method)
=======
- [[notif-server/src/telegram/manager.go.md|MenuManager.BuildActions]] (method: defines_method) — *BuildActions constructs the deterministic, secret-masked action tree for Tele-Remote.*
- [[notif-server/src/telegram/manager.go.md|MenuManager.RebuildMenu]] (method: defines_method) — *RebuildMenu dynamically pulls the configuration map and registers it with the TeleClient.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[notif-server/src/telegram/manager_test.go.md|manager_test.go]] (same_package)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.AddProvider]] (method: calls)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetAlertingConfig]] (method: calls)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetStatus]] (method: calls)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.GetSupportedTypes]] (method: calls)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.ReloadConfig]] (method: calls)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.RemoveProvider]] (method: calls)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.SendTestNotification]] (method: calls)
- [[notif-server/src/telegram/manager_test.go.md|mockMenuController.SetAlertingConfig]] (method: calls)

### 🔌 Consumers (Inbound)
- [[notif-server/cmd/notif-server/main.go.md|main.go]] (calls)
<<<<<<< HEAD
- [[notif-server/src/telegram/manager.go.md|MenuManager.BuildActions]] (method: belongs_to)
- [[notif-server/src/telegram/manager.go.md|MenuManager.RebuildMenu]] (method: belongs_to)
- [[notif-server/src/telegram/manager.go.md|MenuManager]] (struct: belongs_to)
- [[notif-server/src/telegram/manager.go.md|MenuManager]] (struct: defines_method)
- [[notif-server/src/telegram/manager.go.md|NewMenuManager]] (function: belongs_to)
- [[notif-server/src/telegram/manager.go.md|SetupTelegram]] (function: belongs_to)
=======
- [[notif-server/src/telegram/manager.go.md|MenuManager.BuildActions]] (method: belongs_to) — *BuildActions constructs the deterministic, secret-masked action tree for Tele-Remote.*
- [[notif-server/src/telegram/manager.go.md|MenuManager.RebuildMenu]] (method: belongs_to) — *RebuildMenu dynamically pulls the configuration map and registers it with the TeleClient.*
- [[notif-server/src/telegram/manager.go.md|MenuManager]] (struct: belongs_to) — *MenuManager orchestrates the rebuild operations of the Telegram interactive menus.*
- [[notif-server/src/telegram/manager.go.md|MenuManager]] (struct: defines_method) — *MenuManager orchestrates the rebuild operations of the Telegram interactive menus.*
- [[notif-server/src/telegram/manager.go.md|NewMenuManager]] (function: belongs_to) — *NewMenuManager creates a new MenuManager.*
- [[notif-server/src/telegram/manager.go.md|SetupTelegram]] (function: belongs_to) — *SetupTelegram initializes the Tele-Remote client, binds dynamic updates, and registers with Lifecycle Manager.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[notif-server/src/telegram/manager_test.go.md|manager_test.go]] (calls)
- [[notif-server/src/telegram/manager_test.go.md|manager_test.go]] (same_package)
<!-- SYNC:END -->
