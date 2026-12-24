---
source: tele-remote/src/telegram/ui/registry.go
workspace: tele-remote
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:56:58.899910
---

# Mirror: registry.go

## 📝 Description
Automatically generated mirror for `tele-remote/src/telegram/ui/registry.go`.

> **Essential Process**:
> Handles atomic dynamic menu registration, JSON tree parsing, priority ordering, and safe session migration when microservices connect or refresh menus over gRPC. Failure Policy: Reject + ERROR on malformed/oversized menu JSON while preserving any active session.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[tele-remote/src/telegram/ui/menus_test.go.md|menus_test.go]] (calls)
- [[tele-remote/src/telegram/ui/menus_test.go.md|menus_test.go]] (same_package)
- [[tele-remote/src/telegram/ui/registry.go.md|OnComponentConnected]] (function: belongs_to) — *never wipe out an existing valid component session.*
- [[tele-remote/src/telegram/ui/registry.go.md|defaultComponentPriority]] (function: belongs_to)
- [[tele-remote/src/telegram/ui/registry.go.md|extractNumericOrder]] (function: belongs_to)
- [[tele-remote/src/telegram/ui/registry.go.md|hasBinaryControlChars]] (function: belongs_to)
- [[tele-remote/src/telegram/ui/registry.go.md|maxMenuDepth]] (constant: belongs_to)
- [[tele-remote/src/telegram/ui/registry.go.md|maxMenuJSONBytes]] (constant: belongs_to)
- [[tele-remote/src/telegram/ui/registry.go.md|normalizeOrder]] (function: belongs_to)
- [[tele-remote/src/telegram/ui/registry.go.md|parseButton]] (function: belongs_to)
- [[tele-remote/src/telegram/ui/registry.go.md|parseMenuRow]] (function: belongs_to)
- [[tele-remote/src/telegram/ui/registry.go.md|sortByOrder]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
