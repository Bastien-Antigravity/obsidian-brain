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
<<<<<<< HEAD
> Minimal cold-path entrypoint for Tele-Remote: bootstraps AppConfig and logger, constructs the core Controller, publishes ServiceSpec contracts, starts ingress/bot workers, and awaits coordinated graceful shutdown. Failure Policy: Fail-Fast with CRITICAL log and os.Exit(1) on initialization error.
=======
> Entrypoint for the Tele-Remote microservice, bootstrapping config/logging, decrypting Telegram and gRPC security secrets, synchronously binding the gRPC subscriber with Option A X.509 TLS/mTLS credentials, launching the Telegram bot, and publishing contracts. Failure Policy: Fail-Fast with CRITICAL log and os.Exit(1) on missing config, secret decryption failure, or TCP bind error.
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[tele-remote/cmd/tele-remote/contracts.go.md|buildTeleRemoteContracts]] (function: calls)
- [[tele-remote/cmd/tele-remote/contracts.go.md|contracts.go]] (same_package)
- [[tele-remote/src/interfaces/subscriber.go.md|subscriber.go]] (imports)
<<<<<<< HEAD
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.Bind]] (method: calls)
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.ConfigureSecurity]] (method: calls)
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.StartListen]] (method: calls)
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.UpdateRuntimeSecurity]] (method: calls)
- [[tele-remote/src/subscribers/grpc.go.md|NewGrpcSubscriber]] (function: calls)
=======
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.Bind]] (method: calls) — *Bind synchronously binds the configured TCP address on the cold path so startup fails fast on port conflicts.*
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.ConfigureSecurity]] (method: calls) — *ConfigureSecurity validates and initializes Option A TLS/mTLS credentials and auth token on the cold path.*
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.StartListen]] (method: calls) — *StartListen binds the TCP socket (if not already bound via Bind) and serves incoming gRPC component streams.*
- [[tele-remote/src/subscribers/grpc.go.md|GrpcSubscriber.UpdateRuntimeSecurity]] (method: calls) — *UpdateRuntimeSecurity updates TLS enforcement policy and auth token dynamically while retaining valid active creds on...*
- [[tele-remote/src/subscribers/grpc.go.md|NewGrpcSubscriber]] (function: calls) — *NewGrpcSubscriber instantiates a gRPC transport listener bound to ip:port.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[tele-remote/src/subscribers/grpc_test.go.md|grpc_test.go]] (imports)
- [[tele-remote/src/telegram/core/bot.go.md|Bot.SetBurstLimit]] (method: calls)
- [[tele-remote/src/telegram/core/bot.go.md|Bot.Start]] (method: calls)
- [[tele-remote/src/telegram/core/bot.go.md|NewBot]] (function: calls)
- [[tele-remote/src/telegram/core/bot_test.go.md|bot_test.go]] (imports)
- [[tele-remote/src/telegram/routes/routes.go.md|SetupRoutes]] (function: calls) — *SetupRoutes initializes global middlewares, static handlers, and dynamic reply-keyboard routing.*
- [[tele-remote/src/telegram/routes/routes.go.md|routes.go]] (imports)
<<<<<<< HEAD
- [[tele-remote/src/telegram/ui/menus.go.md|OnComponentConnected]] (function: calls)
- [[tele-remote/src/telegram/ui/menus.go.md|PushMainMenuToAdmins]] (function: calls)
=======
- [[tele-remote/src/telegram/ui/menus.go.md|OnComponentConnected]] (function: calls) — *never wipe out an existing valid component session.*
- [[tele-remote/src/telegram/ui/menus.go.md|PushMainMenuToAdmins]] (function: calls) — *PushMainMenuToAdmins proactively pushes the top-level ReplyKeyboard to all configured human admin chats.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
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
