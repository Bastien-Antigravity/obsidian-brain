---
source: tele-remote/src/models/config.go
workspace: tele-remote
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:56:53.746805
---

# Mirror: config.go

## 📝 Description
Automatically generated mirror for `tele-remote/src/models/config.go`.

> **Essential Process**:
> Defines configuration capability schemas and normalization helpers parsed from distributed-config AppConfig for Tele-Remote, supporting YAML string-typed scalars emitted by distributed-config's ProcessNode alongside JSON natives.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[tele-remote/src/models/config.go.md|TeleRemoteCap.UnmarshalJSON]] (method: defines_method) — *produced by distributed-config's YAML ProcessNode (e.g. burst_limit: "60").*

### 🔌 Consumers (Inbound)
- [[tele-remote/src/models/config.go.md|ParseCapBoolDefaultTrue]] (function: belongs_to) — *defaulting to true when omitted or empty while honoring explicit false/0/no.*
- [[tele-remote/src/models/config.go.md|ParseCapBool]] (function: belongs_to) — *ParseCapBool converts boolean or string capability values ("true", "1") into a strict bool.*
- [[tele-remote/src/models/config.go.md|ParseCapInt]] (function: belongs_to) — *ParseCapInt converts JSON integer or YAML-expanded string values into a strict int.*
- [[tele-remote/src/models/config.go.md|TeleRemoteCap.UnmarshalJSON]] (method: belongs_to) — *produced by distributed-config's YAML ProcessNode (e.g. burst_limit: "60").*
- [[tele-remote/src/models/config.go.md|TeleRemoteCap]] (struct: belongs_to) — *TeleRemoteCap matches the shared fleet capability for tele-remote.*
- [[tele-remote/src/models/config.go.md|TeleRemoteCap]] (struct: defines_method) — *TeleRemoteCap matches the shared fleet capability for tele-remote.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
