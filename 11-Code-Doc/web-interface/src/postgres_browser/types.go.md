---
source: web-interface/src/postgres_browser/types.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-11-02 19:46:58.612582
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: types.go

## 📝 Description
Automatically generated mirror for `web-interface/src/postgres_browser/types.go`.

> **Essential Process**:
> Aliases PostgreSQL and TimescaleDB browser DTOs from src/models while preserving the local BrowserHandler adapter binding for HTTP route handlers.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[web-interface/src/postgres_browser/types.go.md|BrowserHandler]] (struct: belongs_to)
- [[web-interface/src/postgres_browser/types.go.md|ColumnInfo]] (struct: belongs_to) — *ColumnInfo aliases models.ColumnInfo.*
- [[web-interface/src/postgres_browser/types.go.md|QueryRequest]] (struct: belongs_to)
- [[web-interface/src/postgres_browser/types.go.md|QueryResponse]] (struct: belongs_to) — *QueryResponse aliases models.QueryResponse.*
- [[web-interface/src/postgres_browser/types.go.md|TableData]] (struct: belongs_to)
- [[web-interface/src/postgres_browser/types.go.md|TableInfo]] (struct: belongs_to) — *TableInfo aliases models.TableInfo.*
- [[web-interface/src/postgres_browser/types.go.md|TimescaleDBCap]] (struct: belongs_to)
- [[web-interface/src/postgres_browser/types.go.md|TimescaleStatsResponse]] (struct: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
