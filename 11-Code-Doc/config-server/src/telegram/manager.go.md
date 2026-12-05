---
microservice: config-server
type: note
status: active
tags:
- '#service/config-server'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `config-server/src/telegram/manager.go`.

> **Essential Process**:
> Binds config-server management operations to the tele-remote interactive Telegram bot interface, publishing hierarchical menus for browsing, editing, and persisting state.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/core/controller.go.md|controller.go]] (imports)
<<<<<<< HEAD
- [[config-server/src/helpers/config_updates.go.md|RedactValue]] (function: calls)
=======
- [[config-server/src/helpers/config_updates.go.md|RedactValue]] (function: calls) — *passwords, secrets, API keys) before writing audit or debug logs.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[config-server/src/helpers/config_updates_test.go.md|config_updates_test.go]] (imports)
- [[config-server/src/telegram/manager.go.md|MenuManager.BuildActions]] (method: defines_method) — *BuildActions constructs the deterministic Telegram action hierarchy from the current configuration map.*
- [[config-server/src/telegram/manager.go.md|MenuManager.RebuildMenu]] (method: defines_method) — *RebuildMenu dynamically pulls the configuration map and registers it with the TeleClient.*
- [[config-server/src/telegram/manager_test.go.md|manager_test.go]] (same_package)
- [[config-server/src/telegram/manager_test.go.md|mockController.DeleteConfig]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockController.ListConfig]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockController.PersistConfig]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockController.ReloadConfig]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockController.SetConfig]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockLogger.Error]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockLogger.Info]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockLogger.Warning]] (method: calls)

### 🔌 Consumers (Inbound)
- [[config-server/cmd/config-server/main.go.md|main.go]] (calls)
- [[config-server/src/telegram/manager.go.md|MenuManager.BuildActions]] (method: belongs_to) — *BuildActions constructs the deterministic Telegram action hierarchy from the current configuration map.*
- [[config-server/src/telegram/manager.go.md|MenuManager.RebuildMenu]] (method: belongs_to) — *RebuildMenu dynamically pulls the configuration map and registers it with the TeleClient.*
- [[config-server/src/telegram/manager.go.md|MenuManager]] (struct: belongs_to) — *MenuManager orchestrates the rebuild operations of the Telegram interactive menus.*
- [[config-server/src/telegram/manager.go.md|MenuManager]] (struct: defines_method) — *MenuManager orchestrates the rebuild operations of the Telegram interactive menus.*
- [[config-server/src/telegram/manager.go.md|NewMenuManager]] (function: belongs_to) — *NewMenuManager creates a new MenuManager.*
- [[config-server/src/telegram/manager.go.md|SetupTelegram]] (function: belongs_to) — *SetupTelegram initializes the Tele-Remote client, binds dynamic updates, and registers with Lifecycle Manager.*
- [[config-server/src/telegram/manager_test.go.md|manager_test.go]] (calls)
- [[config-server/src/telegram/manager_test.go.md|manager_test.go]] (same_package)
<!-- SYNC:END -->
