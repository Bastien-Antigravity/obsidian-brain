---
source: web-interface/src/postgres_browser/handler.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-11-02 19:46:58.608866
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: handler.go

## 📝 Description
Automatically generated mirror for `web-interface/src/postgres_browser/handler.go`.

> **Essential Process**:
> HTTP router registration and lazy initialization worker for the PostgreSQL and TimescaleDB browser endpoints.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[web-interface/src/postgres_browser/explorer.go.md|explorer.go]] (calls)
- [[web-interface/src/postgres_browser/explorer.go.md|explorer.go]] (same_package)
- [[web-interface/src/postgres_browser/handler.go.md|RegisterPostgresBrowserRoutes]] (function: belongs_to) — *RegisterPostgresBrowserRoutes maps browser HTTP endpoints and returns the wrapped handler.*
- [[web-interface/src/postgres_browser/handler.go.md|isCallerIAMAdmin]] (function: belongs_to)
- [[web-interface/src/postgres_browser/handler.go.md|isSensitiveIAMColumn]] (function: belongs_to)
- [[web-interface/src/postgres_browser/query_runner.go.md|query_runner.go]] (calls)
- [[web-interface/src/postgres_browser/query_runner.go.md|query_runner.go]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
