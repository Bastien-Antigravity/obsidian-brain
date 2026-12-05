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
Automatically generated mirror for `obsidian-brain/01-Strategic-Nexus/cmd/strategic-nexus/main.go`.

> **Essential Process**:
> Boots and initializes the 01-Strategic-Nexus Go microservice. Sets up validated AppConfig/VERSION.txt version logging, TimescaleDB connectivity, Gemini API key, CLI subcommand dispatch, or background REST + Telegram adapters. Failure Policy: Fail-Fast with os.Exit(1) if AppConfig fails to load; WARNING and volatile/headless continuation only when optional DB or REST capabilities are absent.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller.go.md|NewStrategicController]] (function: calls) — *NewStrategicController constructs a StrategicController bound to store, evolution, and logger interfaces.*
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller.go.md|StrategicController.ProcessCommand]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller_test.go.md|dummyLogger.Error]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller_test.go.md|dummyLogger.Info]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller_test.go.md|dummyLogger.Warning]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/evolution/pipeline.go.md|NewEvolutionPipeline]] (function: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|MFEClient.Stop]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|NewMFEClient]] (function: calls) — *NewMFEClient constructs a REST adapter bound to an explicit listenAddr.*
- [[obsidian-brain/01-Strategic-Nexus/src/store/db.go.md|DBManager.Close]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/store/db.go.md|NewDBManager]] (function: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/telegram/telegram_client.go.md|NewTelegramClient]] (function: calls) — *NewTelegramClient constructs a TelegramClient bound to CommandProcessor and Logger interfaces.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/01-Strategic-Nexus/cmd/strategic-nexus/main.go.md|main]] (function: belongs_to)
<!-- SYNC:END -->
