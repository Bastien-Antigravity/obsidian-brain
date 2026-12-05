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
Automatically generated mirror for `notif-server/cmd/notif-server/main.go`.

> **Essential Process**:
> Application entry point for the notif-server daemon. Initializes configuration, logging, pre-flight Telegram token verification, and the core notification engine. Manages the dual-protocol server lifecycle and graceful shutdown. Failure Policy: Fail-Fast at cold boot on invalid configuration or rejected credentials; redact secrets on all transport error logs.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/src/core/controller.go.md|NewController]] (function: calls) — *NewController creates a new Controller instance.*
- [[notif-server/src/core/controller.go.md|controller.go]] (imports)
- [[notif-server/src/core/notifier.go.md|NewNotifier]] (function: calls) — *NewNotifier creates a new instance of the notification service.*
- [[notif-server/src/core/notifier.go.md|Notifier.SetOnUpdate]] (method: calls) — *SetOnUpdate safely registers a callback invoked whenever alerting configuration reloads.*
- [[notif-server/src/rest/contracts.go.md|BuildExchangeContracts]] (function: calls) — *BuildExchangeContracts constructs the exhaustive contract catalog from notif-server sources.*
- [[notif-server/src/rest/mfe.js.md|mfe.js]] (imports)
- [[notif-server/src/rest/rest_handler.go.md|NewRESTHandler]] (function: calls) — *NewRESTHandler creates a new RESTHandler instance.*
- [[notif-server/src/rest/rest_handler.go.md|RESTHandler.SetAppConfig]] (method: calls) — *SetAppConfig attaches the ecosystem AppConfig for live endpoint resolution in /api/v1/contracts.*
- [[notif-server/src/rest/rest_handler.go.md|RESTHandler.StartServer]] (method: calls) — *StartServer starts an HTTP server for the REST API on the specified address.*
- [[notif-server/src/sanitizer/sanitizer.go.md|RedactSecrets]] (function: calls) — *from error strings and telemetry messages.*
- [[notif-server/src/sanitizer/sanitizer.go.md|sanitizer.go]] (imports)
- [[notif-server/src/server/server.go.md|NewServer]] (function: calls) — *NewServer creates a new Notification Server.*
<<<<<<< HEAD
- [[notif-server/src/server/server.go.md|Server.Start]] (method: calls)
- [[notif-server/src/server/server.go.md|Server.Stop]] (method: calls)
=======
- [[notif-server/src/server/server.go.md|Server.Start]] (method: calls) — *Start listens for incoming TCP and gRPC connections.*
- [[notif-server/src/server/server.go.md|Server.Stop]] (method: calls) — *waiting for active client handlers to exit.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[notif-server/src/server/server.go.md|server.go]] (imports)
- [[notif-server/src/telegram/manager.go.md|SetupTelegram]] (function: calls) — *SetupTelegram initializes the Tele-Remote client, binds dynamic updates, and registers with Lifecycle Manager.*
- [[notif-server/src/telegram/manager_test.go.md|manager_test.go]] (imports)

### 🔌 Consumers (Inbound)
- [[notif-server/cmd/notif-server/main.go.md|main]] (function: belongs_to)
- [[notif-server/cmd/notif-server/main.go.md|verifyTelegramConfig]] (function: belongs_to) — *Fails fast if the token is missing, cannot be decrypted, or fails Telegram API verification.*
- [[notif-server/cmd/notif-server/main.go.md|verifyTelegramToken]] (function: belongs_to) — *Any transport or URL error is scrubbed via sanitizer.RedactSecrets so the bot token never leaks.*
- [[notif-server/cmd/notif-server/main_test.go.md|main_test.go]] (calls)
- [[notif-server/cmd/notif-server/main_test.go.md|main_test.go]] (same_package)
<!-- SYNC:END -->
