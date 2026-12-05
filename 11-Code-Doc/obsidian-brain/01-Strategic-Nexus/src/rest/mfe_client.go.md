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
Automatically generated mirror for `obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go`.

> **Essential Process**:
> HTTP REST server adapter exposing /status and /command endpoints for frontend OpenMFE widgets to query Strategic-Nexus status and dispatch strategic commands. Failure Policy: Method/decode validation returns 4xx; bounded HTTP read/idle timeouts.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller.go.md|StrategicController.ProcessCommand]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller_test.go.md|dummyLogger.Error]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/core/controller_test.go.md|dummyLogger.Info]] (method: calls)
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|MFEClient.Start]] (method: defines_method)
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|MFEClient.Stop]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/01-Strategic-Nexus/cmd/strategic-nexus/main.go.md|main.go]] (calls)
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|Logger]] (interface: belongs_to) — *NewMFEClient constructs a REST adapter bound to an explicit listenAddr.*
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|MFEClient.Start]] (method: belongs_to)
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|MFEClient.Stop]] (method: belongs_to)
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|MFEClient]] (struct: belongs_to) — *MFEClient wraps the HTTP REST server adapter for Strategic-Nexus.*
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|MFEClient]] (struct: defines_method) — *MFEClient wraps the HTTP REST server adapter for Strategic-Nexus.*
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|NewMFEClient]] (function: belongs_to) — *NewMFEClient constructs a REST adapter bound to an explicit listenAddr.*
- [[obsidian-brain/01-Strategic-Nexus/src/rest/mfe_client.go.md|StrategicController]] (interface: belongs_to)
<!-- SYNC:END -->
