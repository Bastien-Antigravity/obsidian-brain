---
source: web-interface/src/postgres_browser/config_discovery.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T16:48:43.131963+00:00
---

# Mirror: config_discovery.go

## 📝 Description
Automatically generated mirror for `web-interface/src/postgres_browser/config_discovery.go`.

> **Essential Process**:
> Dynamically discovers every database name (db_name / dbname) and read-only connection candidate declared across all AppConfig capabilities (rag_engine, watchdog_agent, timescale_db, and domain microservices). Failure Policy: Never invent hardcoded host/port defaults; in Docker/production stay strictly on the configured read-only browser role; in native local dev allow read-only fallback credentials inside explicit READ ONLY transactions.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/postgres_browser/config_discovery.go.md|BrowserHandler.openReadOnlyDBForTarget]] (method: defines_method)
- [[web-interface/src/postgres_browser/config_discovery.go.md|BrowserHandler.resolveCandidateDBConfigs]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[web-interface/src/postgres_browser/config_discovery.go.md|BrowserHandler.openReadOnlyDBForTarget]] (method: belongs_to)
- [[web-interface/src/postgres_browser/config_discovery.go.md|BrowserHandler.resolveCandidateDBConfigs]] (method: belongs_to)
- [[web-interface/src/postgres_browser/config_discovery.go.md|BrowserHandler]] (struct: defines_method)
- [[web-interface/src/postgres_browser/config_discovery.go.md|DiscoverConfiguredDatabases]] (function: belongs_to) — *generic infrastructure defaults so primary ecosystem databases surface first.*
- [[web-interface/src/postgres_browser/config_discovery.go.md|appendUniqueString]] (function: belongs_to)
- [[web-interface/src/postgres_browser/config_discovery.go.md|databaseBindingPriority]] (function: belongs_to)
- [[web-interface/src/postgres_browser/config_discovery.go.md|poolForConfig]] (function: belongs_to)
- [[web-interface/src/postgres_browser/contracts_test.go.md|contracts_test.go]] (calls)
- [[web-interface/src/postgres_browser/contracts_test.go.md|contracts_test.go]] (same_package)
- [[web-interface/src/postgres_browser/mcd.go.md|mcd.go]] (calls)
- [[web-interface/src/postgres_browser/mcd.go.md|mcd.go]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
