---
microservice: tele-remote
type: note
status: active
tags:
- '#service/tele-remote'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `tele-remote/cmd/tele-remote/main.go`.

> **Essential Process**:
> Minimal cold-path entrypoint for Tele-Remote: bootstraps AppConfig and logger, constructs the core Controller, publishes ServiceSpec contracts, starts ingress/bot workers, and awaits coordinated graceful shutdown. Failure Policy: Fail-Fast with CRITICAL log and os.Exit(1) on initialization error.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[tele-remote/cmd/tele-remote/contracts.go.md|buildTeleRemoteContracts]] (function: calls)
- [[tele-remote/cmd/tele-remote/contracts.go.md|contracts.go]] (same_package)
- [[tele-remote/src/interfaces/subscriber.go.md|subscriber.go]] (imports)
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.Bind]] (method: calls)
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.ConfigureSecurity]] (method: calls)
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.StartListen]] (method: calls)
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.UpdateRuntimeSecurity]] (method: calls)
- [[tele-remote/src/subscribers/grpc.go.md|NewGrpcSubscriber]] (function: calls)
- [[tele-remote/src/subscribers/grpc_test.go.md|grpc_test.go]] (imports)
- [[tele-remote/src/telegram/core/bot.go.md|Bot.SetBurstLimit]] (method: calls)
- [[tele-remote/src/telegram/core/bot.go.md|Bot.Start]] (method: calls)
- [[tele-remote/src/telegram/core/bot.go.md|NewBot]] (function: calls)
- [[tele-remote/src/telegram/core/bot_test.go.md|bot_test.go]] (imports)
- [[tele-remote/src/telegram/routes/routes.go.md|SetupRoutes]] (function: calls) — *SetupRoutes initializes global middlewares, static handlers, and dynamic reply-keyboard routing.*
- [[tele-remote/src/telegram/routes/routes.go.md|routes.go]] (imports)
- [[tele-remote/src/telegram/ui/menus.go.md|OnComponentConnected]] (function: calls)
- [[tele-remote/src/telegram/ui/menus.go.md|PushMainMenuToAdmins]] (function: calls)
- [[tele-remote/src/telegram/ui/menus_test.go.md|MockLogger.Critical]] (method: calls)
- [[tele-remote/src/telegram/ui/menus_test.go.md|MockLogger.Error]] (method: calls)
- [[tele-remote/src/telegram/ui/menus_test.go.md|MockLogger.Info]] (method: calls)
- [[tele-remote/src/telegram/ui/menus_test.go.md|MockLogger.Warning]] (method: calls)
- [[tele-remote/src/telegram/ui/menus_test.go.md|menus_test.go]] (imports)
- [[tele-remote/src/telegram/ui/menus_test.go.md|mockTelegramServer.Close]] (method: calls)

### 🔌 Consumers (Inbound)
- [[tele-remote/cmd/tele-remote/main.go.md|TeleRemoteCap]] (struct: belongs_to)
- [[tele-remote/cmd/tele-remote/main.go.md|buildTLSPolicy]] (function: belongs_to)
- [[tele-remote/cmd/tele-remote/main.go.md|decryptOptionalSecret]] (function: belongs_to)
- [[tele-remote/cmd/tele-remote/main.go.md|main]] (function: belongs_to)
- [[tele-remote/cmd/tele-remote/main.go.md|parseCapBool]] (function: belongs_to)
<!-- SYNC:END -->
