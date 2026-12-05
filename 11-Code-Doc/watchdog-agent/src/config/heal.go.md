---
microservice: watchdog-agent
type: note
status: active
tags:
- '#service/watchdog-agent'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `watchdog-agent/src/config/heal.go`.

> **Essential Process**:
> Automated configuration symlink self-healing subsystem. Audits, verifies, and repairs top-level ecosystem standalone.yaml symlinks pointing to the authoritative native.yaml template without creating missing directories.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[watchdog-agent/src/supervisor/supervisor.go.md|LogInfo]] (function: calls)
- [[watchdog-agent/src/supervisor/types.go.md|types.go]] (imports)

### 🔌 Consumers (Inbound)
- [[watchdog-agent/main.go.md|main.go]] (calls)
- [[watchdog-agent/main.go.md|main.go]] (imports)
<<<<<<< HEAD
- [[watchdog-agent/src/config/heal.go.md|HealSymlinks]] (function: belongs_to) — *HealSymlinks heals ecosystem configuration symlinks pointing to the central native.yaml.*
=======
- [[watchdog-agent/src/config/heal.go.md|HealSymlinks]] (function: belongs_to) — *HealSymlinks heals ecosystem configuration symlinks pointing to the central native.yaml*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[watchdog-agent/src/config/heal.go.md|SymlinkTarget]] (struct: belongs_to)
- [[watchdog-agent/src/config/heal.go.md|safeLinkOrCopy]] (function: belongs_to)
<!-- SYNC:END -->
