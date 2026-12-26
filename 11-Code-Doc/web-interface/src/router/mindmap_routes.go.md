---
source: web-interface/src/router/mindmap_routes.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-25T22:31:44.979101+00:00
---

# Mirror: mindmap_routes.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/mindmap_routes.go`.

> **Essential Process**:
> Synthesizes the Milanote-style 8-topic Ecosystem Mind Map API (GET /api/v1/ecosystem/mindmap) plus sandboxed deep-zoom endpoints (GET /api/v1/ecosystem/code & GET /api/v1/ecosystem/vault-zone) uniting live AppConfig, OpenMFE ExchangeContracts, WireTap links, transversal Mermaid sequences, PostgreSQL/TimescaleDB MCDs (obsidiandb + maindb), GitHub tiers, 5 mechanical audit engines, live Obsidian vault zones, Squad personas, and polyglot source-code/function AST inspection. Failure Policy: Degrade cleanly if DB, vault, or workspace repos are offline; fail closed (400) on path traversal or protected secret files.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/graph/code_inspector.go.md|InspectRepositoryCode]] (function: calls) — *InspectRepositoryCode inspects a workspace repository at repo, file, or symbol zoom depth.*
- [[web-interface/src/graph/code_inspector.go.md|code_inspector.go]] (imports)
- [[web-interface/src/graph/vault_doc.go.md|ListSquadPersonas]] (function: calls) — *ListSquadPersonas dynamically discovers AI Squad personas from 07-Core-KMS/Role-Prompts.*
- [[web-interface/src/graph/vault_doc.go.md|ListVaultZoneDocs]] (function: calls) — *with strict symlink confinement inside the resolved vault root.*
- [[web-interface/src/graph/vault_doc.go.md|vault_doc.go]] (imports)
- [[web-interface/src/models/mindmap.go.md|mindmap.go]] (imports)

### 🔌 Consumers (Inbound)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (calls)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)
- [[web-interface/src/router/mindmap_routes.go.md|BuildEcosystemMindMap]] (function: belongs_to) — *BuildEcosystemMindMap constructs all 8 dynamic Milanote perspective topic boards.*
- [[web-interface/src/router/mindmap_routes.go.md|buildArchitectureLens]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildConnectionsLens]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildContractFallbackCodeZoom]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildDataMCDLens]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildFlowSequenceMermaid]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildFlowsLens]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildGovernanceLens]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildKnowledgeLens]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildOverviewLens]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|buildRulesLens]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|collectMindMapDatabases]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|countMindMapNodes]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|firstNonEmptyStr]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|protocolCodeRepo]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|registerMindMapRoutes]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|sanitizeMermaidID]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|serviceCodeRepo]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|stageStatus]] (function: belongs_to)
- [[web-interface/src/router/mindmap_routes.go.md|statusColor]] (function: belongs_to)
- [[web-interface/src/server/gateway.go.md|gateway.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
