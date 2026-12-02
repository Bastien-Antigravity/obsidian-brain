---
source: notif-server/cmd/libnotif/main.go
workspace: notif-server
type: code-mirror
status: auto-generated
last_sync: 2026-10-11 22:43:29.304811
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: main.go

## 📝 Description
Automatically generated mirror for `notif-server/cmd/libnotif/main.go`.

> **Essential Process**:
> CGO shared library bridge exporting C ABI functions for dispatching direct, multi-channel notifications to notif-server over gRPC (Port 1027). Failure Policy: Fail-Fast on empty target address; evict broken gRPC channels on transport failure and record thread-local C error diagnostics.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[notif-server/notif/libnotif/libnotif.h.md|get_c_last_error]] (function: calls)
- [[notif-server/notif/libnotif/libnotif.h.md|set_c_last_error]] (function: calls)
- [[notif-server/src/schemas/protobuf/notif_service.pb.go.md|notif_service.pb.go]] (imports)
- [[notif-server/src/schemas/protobuf/notif_service_grpc.pb.go.md|NewNotifServiceClient]] (function: calls)

### 🔌 Consumers (Inbound)
- [[notif-server/cmd/libnotif/main.go.md|Notif_Close]] (function: belongs_to) — *export Notif_Close*
- [[notif-server/cmd/libnotif/main.go.md|Notif_FreeString]] (function: belongs_to) — *export Notif_FreeString*
- [[notif-server/cmd/libnotif/main.go.md|Notif_GetLastError]] (function: belongs_to) — *export Notif_GetLastError*
- [[notif-server/cmd/libnotif/main.go.md|Notif_SendWithTimeout]] (function: belongs_to) — *export Notif_SendWithTimeout*
- [[notif-server/cmd/libnotif/main.go.md|Notif_Send]] (function: belongs_to) — *export Notif_Send*
- [[notif-server/cmd/libnotif/main.go.md|evictClient]] (function: belongs_to)
- [[notif-server/cmd/libnotif/main.go.md|getOrInitClient]] (function: belongs_to)
- [[notif-server/cmd/libnotif/main.go.md|main]] (function: belongs_to)
- [[notif-server/cmd/libnotif/main.go.md|setLastError]] (function: belongs_to)
- [[notif-server/notif/cpp/NotificationClient.hpp.md|NotificationClient.hpp]] (calls)
- [[notif-server/notif/python/notif/__init__.py.md|__init__.py]] (calls)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
