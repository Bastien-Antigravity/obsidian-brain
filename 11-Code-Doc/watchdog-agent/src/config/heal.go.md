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
- None detected

### 🔌 Consumers (Inbound)
- [[watchdog-agent/src/config/heal.go.md|HealSymlinks]] (function: belongs_to) — *HealSymlinks heals ecosystem configuration symlinks pointing to the central native.yaml.*
- [[watchdog-agent/src/config/heal.go.md|SymlinkTarget]] (struct: belongs_to) — *SymlinkTarget pairs a workspace-relative link location with its expected relative target.*
- [[watchdog-agent/src/config/heal.go.md|healLog]] (function: belongs_to)
- [[watchdog-agent/src/config/heal.go.md|safeLinkOrCopy]] (function: belongs_to)
<!-- SYNC:END -->
