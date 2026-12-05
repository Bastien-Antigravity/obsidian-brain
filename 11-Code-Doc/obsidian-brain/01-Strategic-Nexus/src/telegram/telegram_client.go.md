---
microservice: 01-Strategic-Nexus
type: note
status: active
tags:
- '#service/01-Strategic-Nexus'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go`.

> **Essential Process**:
> Telegram subscriber interface adapter listening to remote command channels for 01-Strategic-Nexus.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller_test.go.md|dummyLogger.Info]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go.md|TelegramClient.Start]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/01-Strategic-Nexus/cmd/strategic-nexus/main.go.md|main.go]] (calls)
- [[obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go.md|Logger]] (interface: belongs_to) — *NewTelegramClient constructs a TelegramClient bound to CommandProcessor and Logger interfaces.*
- [[obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go.md|NewTelegramClient]] (function: belongs_to) — *NewTelegramClient constructs a TelegramClient bound to CommandProcessor and Logger interfaces.*
- [[obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go.md|StrategicController]] (interface: belongs_to)
- [[obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go.md|TelegramClient.Start]] (method: belongs_to)
- [[obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go.md|TelegramClient]] (struct: belongs_to) — *TelegramClient adapts remote Telegram control triggers onto CommandProcessor.*
- [[obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go.md|TelegramClient]] (struct: defines_method) — *TelegramClient adapts remote Telegram control triggers onto CommandProcessor.*
<!-- SYNC:END -->
