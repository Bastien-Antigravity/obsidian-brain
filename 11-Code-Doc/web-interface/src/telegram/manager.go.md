---
microservice: web-interface
type: note
status: active
tags:
- '#service/web-interface'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `web-interface/src/telegram/manager.go`.

> **Essential Process**:
> Manages the Telegram bot integration and interactive control menu for the web-interface microservice via Tele-Remote.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/core/controller.go.md|Controller.CheckDatabase]] (method: calls) — *CheckDatabase checks database availability dynamically by querying the current appConfig.*
- [[web-interface/src/core/controller.go.md|Controller.GetStatus]] (method: calls) — *GetStatus returns metadata about the web-interface runtime.*
- [[web-interface/src/core/controller.go.md|controller.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|Registry.Register]] (method: calls)
- [[web-interface/src/server/facade.go.md|ServerFacade.Start]] (method: calls)
<<<<<<< HEAD
- [[web-interface/src/telegram/manager.go.md|MenuManager.BuildMenu]] (method: defines_method) — *BuildMenu dynamically updates actions with custom callbacks for the Telegram bot.*
=======
- [[web-interface/src/telegram/manager.go.md|MenuManager.BuildMenu]] (method: defines_method) — *BuildMenu dynamically updates actions with custom callbacks for the Telegram bot*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (calls)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (imports)
<<<<<<< HEAD
- [[web-interface/src/telegram/manager.go.md|MenuManager.BuildMenu]] (method: belongs_to) — *BuildMenu dynamically updates actions with custom callbacks for the Telegram bot.*
- [[web-interface/src/telegram/manager.go.md|MenuManager]] (struct: belongs_to) — *MenuManager orchestrates telegram interactive menus for the web-interface.*
- [[web-interface/src/telegram/manager.go.md|MenuManager]] (struct: defines_method) — *MenuManager orchestrates telegram interactive menus for the web-interface.*
- [[web-interface/src/telegram/manager.go.md|NewMenuManager]] (function: belongs_to) — *NewMenuManager creates a new MenuManager.*
- [[web-interface/src/telegram/manager.go.md|SetupTelegram]] (function: belongs_to) — *SetupTelegram initializes the Tele-Remote client, registers callbacks, and hooks into lifecycle.*
=======
- [[web-interface/src/telegram/manager.go.md|MenuManager.BuildMenu]] (method: belongs_to) — *BuildMenu dynamically updates actions with custom callbacks for the Telegram bot*
- [[web-interface/src/telegram/manager.go.md|MenuManager]] (struct: belongs_to) — *MenuManager orchestrates telegram interactive menus for the web-interface*
- [[web-interface/src/telegram/manager.go.md|MenuManager]] (struct: defines_method) — *MenuManager orchestrates telegram interactive menus for the web-interface*
- [[web-interface/src/telegram/manager.go.md|NewMenuManager]] (function: belongs_to) — *NewMenuManager creates a new MenuManager*
- [[web-interface/src/telegram/manager.go.md|SetupTelegram]] (function: belongs_to) — *SetupTelegram initializes the Tele-Remote client, registers callbacks, and hooks into lifecycle*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
<!-- SYNC:END -->
