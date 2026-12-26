---
source: web-interface/src/postgres_browser/mcd.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T16:48:43.136301+00:00
---

# Mirror: mcd.go

## 📝 Description
Automatically generated mirror for `web-interface/src/postgres_browser/mcd.go`.

> **Essential Process**:
> Introspects live PostgreSQL and TimescaleDB system catalogs via pg_catalog (immune to information_schema ownership hiding) across all AppConfig-declared databases (obsidiandb, maindb, etc.), enriched by live HTTP/OpenMFE SQL ExchangeContracts for microservice ownership and resilient offline discovery. Failure Policy: Enforce bounded 5s read-only transaction timeouts; never silently substitute another database when a requested database fails.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/postgres_browser/config_discovery.go.md|BrowserHandler.openReadOnlyDBForTarget]] (method: calls)
- [[web-interface/src/postgres_browser/config_discovery.go.md|DiscoverConfiguredDatabases]] (function: calls) — *generic infrastructure defaults so primary ecosystem databases surface first.*
- [[web-interface/src/postgres_browser/config_discovery.go.md|appendUniqueString]] (function: calls)
- [[web-interface/src/postgres_browser/config_discovery.go.md|config_discovery.go]] (same_package)
- [[web-interface/src/postgres_browser/mcd.go.md|BrowserHandler.GetDatabaseMCD]] (method: defines_method) — *GetDatabaseMCD introspects live PostgreSQL/TimescaleDB catalogs and returns the MCD payload.*
- [[web-interface/src/postgres_browser/mcd.go.md|BrowserHandler.buildMCDSnapshot]] (method: defines_method)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Close]] (method: calls)
- [[web-interface/src/server/iam_integration_test.go.md|iamTestLogger.Error]] (method: calls)

### 🔌 Consumers (Inbound)
- [[web-interface/src/postgres_browser/contracts_test.go.md|contracts_test.go]] (calls)
- [[web-interface/src/postgres_browser/contracts_test.go.md|contracts_test.go]] (same_package)
- [[web-interface/src/postgres_browser/mcd.go.md|BrowserHandler.GetDatabaseMCD]] (method: belongs_to) — *GetDatabaseMCD introspects live PostgreSQL/TimescaleDB catalogs and returns the MCD payload.*
- [[web-interface/src/postgres_browser/mcd.go.md|BrowserHandler.buildMCDSnapshot]] (method: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|BrowserHandler]] (struct: defines_method) — *GetDatabaseMCD introspects live PostgreSQL/TimescaleDB catalogs and returns the MCD payload.*
- [[web-interface/src/postgres_browser/mcd.go.md|BuildDatabaseMCDSnapshot]] (function: belongs_to) — *BuildDatabaseMCDSnapshot exposes live MCD introspection for internal callers (e.g. Mind Map API).*
- [[web-interface/src/postgres_browser/mcd.go.md|baselineMCDRoles]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|buildCreationPipeline]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|buildOfflineOrContractMCD]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|classifyMCDSchema]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|extractPolicyDuration]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|firstBindingName]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|introspectDatabaseMCD]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|markActiveBinding]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|mcdLiveRole]] (struct: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|mcdRawColumn]] (struct: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|mcdRawConstraint]] (struct: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|mcdRawHypertable]] (struct: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|mergeDatabaseBindings]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|scanLocalInitSQLPipeline]] (function: belongs_to)
- [[web-interface/src/postgres_browser/mcd.go.md|synthesizeDatabaseMCD]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
