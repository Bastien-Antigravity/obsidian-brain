---
source: notif-server/src/sanitizer/sanitizer.go
workspace: notif-server
type: code-mirror
status: auto-generated
last_sync: 2026-11-18 03:39:57.316134
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: sanitizer.go

## 📝 Description
Automatically generated mirror for `notif-server/src/sanitizer/sanitizer.go`.

> **Essential Process**:
> Provides the standard, exhaustive security sanitization and secret-redaction library for notif-server. Enforces deny-by-default config exposure for web-interface, strips injection characters from headers and filenames, and scrubs credentials from logs and error telemetry.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[notif-server/cmd/notif-server/main.go.md|main.go]] (calls)
- [[notif-server/cmd/notif-server/main.go.md|main.go]] (imports)
- [[notif-server/src/grpc_control/service.go.md|service.go]] (calls)
- [[notif-server/src/grpc_control/service.go.md|service.go]] (imports)
- [[notif-server/src/notifiers/discord.go.md|discord.go]] (calls)
- [[notif-server/src/notifiers/discord.go.md|discord.go]] (imports)
- [[notif-server/src/notifiers/gmail.go.md|gmail.go]] (calls)
- [[notif-server/src/notifiers/gmail.go.md|gmail.go]] (imports)
- [[notif-server/src/notifiers/matrix.go.md|matrix.go]] (calls)
- [[notif-server/src/notifiers/matrix.go.md|matrix.go]] (imports)
- [[notif-server/src/notifiers/telegram.go.md|telegram.go]] (calls)
- [[notif-server/src/notifiers/telegram.go.md|telegram.go]] (imports)
- [[notif-server/src/sanitizer/sanitizer.go.md|IsPublicField]] (function: belongs_to) — *Uses a deny-by-default allowlist: any unknown field, ENC(...) value, or embedded secret URL returns false.*
- [[notif-server/src/sanitizer/sanitizer.go.md|MaskedPlaceholder]] (constant: belongs_to) — *MaskedPlaceholder is the canonical placeholder returned to UIs for sensitive fields.*
- [[notif-server/src/sanitizer/sanitizer.go.md|RedactSecrets]] (function: belongs_to) — *from error strings and telemetry messages.*
- [[notif-server/src/sanitizer/sanitizer.go.md|SanitizeFilename]] (function: belongs_to) — *quotes, backslashes, and MIME parameter delimiters.*
- [[notif-server/src/sanitizer/sanitizer.go.md|SanitizeHeader]] (function: belongs_to) — *and Unicode line/paragraph separators to prevent MIME/HTTP header injection.*
- [[notif-server/src/sanitizer/sanitizer_test.go.md|sanitizer_test.go]] (calls)
- [[notif-server/src/sanitizer/sanitizer_test.go.md|sanitizer_test.go]] (same_package)
- [[notif-server/src/telegram/manager.go.md|manager.go]] (calls)
- [[notif-server/src/telegram/manager.go.md|manager.go]] (imports)
- [[notif-server/src/telegram/manager_test.go.md|manager_test.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
