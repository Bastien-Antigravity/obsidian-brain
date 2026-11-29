---
source: obsidian-brain/08-Squad-Agent/src/web/static/mfe.js
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:34.529745
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: mfe.js

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/web/static/mfe.js`.

> **Essential Process**:
> OpenMFE web component for 08-Squad-Agent (<squad-agent-mfe>), encapsulating autonomous agent mode switching, subcommand execution streaming, interactive collaborative chat, and dynamic exchange contract inspection.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/telegram/manager.py.md|push]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.appendChatMessage]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.bindSquadTabs]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.connectedCallback]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.disconnectedCallback]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.handleUserSend]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadActiveMode]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadAll]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadChatHistory]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadCommands]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadContracts]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadStatus]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.printTerminalLine]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.removeThinkingIndicator]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.renderSessionList]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.renderSkeleton]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.runCommand]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.setProcessingState]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.setupEventListeners]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.showThinkingIndicator]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.startChatStream]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.switchMode]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.switchSession]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.updateLastUserBadge]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.updateUI]] (method: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.updateUserBadge]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SatelliteSquadAgentMFE]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.appendChatMessage]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.bindSquadTabs]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.connectedCallback]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.disconnectedCallback]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.handleUserSend]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadActiveMode]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadAll]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadChatHistory]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadCommands]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadContracts]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.loadStatus]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.printTerminalLine]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.removeThinkingIndicator]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.renderSessionList]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.renderSkeleton]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.runCommand]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.setProcessingState]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.setupEventListeners]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.showThinkingIndicator]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.startChatStream]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.switchMode]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.switchSession]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.updateLastUserBadge]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.updateUI]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE.updateUserBadge]] (method: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|SquadAgentMFE]] (class: defines_method)
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|getSquadLogger]] (function: belongs_to) — *OpenMFE web component for 08-Squad-Agent (<squad-agent-mfe>), encapsulating*
- [[obsidian-brain/08-Squad-Agent/src/web/static/mfe.js.md|sendMsg]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
