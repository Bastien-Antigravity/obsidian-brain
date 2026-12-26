---
source: web-interface/src/models/mindmap.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-25T22:31:44.434872+00:00
---

# Mirror: mindmap.go

## 📝 Description
Automatically generated mirror for `web-interface/src/models/mindmap.go`.

> **Essential Process**:
> Defines hierarchical Mind Map, Milanote spatial board, polyglot code/symbol zoom, and Obsidian vault zone DTOs powering /MindMap and its backing APIs (/api/v1/ecosystem/{mindmap,code,vault-zone}).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[web-interface/src/graph/code_inspector.go.md|code_inspector.go]] (imports)
- [[web-interface/src/graph/vault_doc.go.md|vault_doc.go]] (imports)
- [[web-interface/src/models/mindmap.go.md|CodeFileSummary]] (struct: belongs_to) — *CodeFileSummary summarizes a single source file inside an architectural SoC layer column.*
- [[web-interface/src/models/mindmap.go.md|CodeHeaderBlocks]] (struct: belongs_to) — *CodeHeaderBlocks stores extracted Bastien Triple-Block header metadata from a source file.*
- [[web-interface/src/models/mindmap.go.md|CodeLayerGroup]] (struct: belongs_to) — *CodeLayerGroup groups repository files by Bastien Universal SoC Ring architectural role.*
- [[web-interface/src/models/mindmap.go.md|CodeSymbol]] (struct: belongs_to) — *CodeSymbol describes a parsed function, method, struct, interface, class, trait, or schema item.*
- [[web-interface/src/models/mindmap.go.md|CodeZoomResponse]] (struct: belongs_to) — *CodeZoomResponse is returned by GET /api/v1/ecosystem/code across repo, file, and symbol modes.*
- [[web-interface/src/models/mindmap.go.md|EcosystemMindMapResponse]] (struct: belongs_to) — *EcosystemMindMapResponse is returned by GET /api/v1/ecosystem/mindmap.*
- [[web-interface/src/models/mindmap.go.md|MindMapAction]] (struct: belongs_to) — *MindMapAction defines a 1-click navigation or document-drawer action on a node.*
- [[web-interface/src/models/mindmap.go.md|MindMapLens]] (struct: belongs_to) — *MindMapLens packages one complete topic board / perspective over the live ecosystem.*
- [[web-interface/src/models/mindmap.go.md|MindMapNode]] (struct: belongs_to) — *MindMapNode represents a browsable hierarchical node in a perspective board or tree.*
- [[web-interface/src/models/mindmap.go.md|VaultZoneDocItem]] (struct: belongs_to) — *VaultZoneDocItem describes a markdown document discovered inside an Obsidian vault zone.*
- [[web-interface/src/models/mindmap.go.md|VaultZoneDocsResponse]] (struct: belongs_to) — *VaultZoneDocsResponse is returned by GET /api/v1/ecosystem/vault-zone.*
- [[web-interface/src/postgres_browser/contracts_test.go.md|contracts_test.go]] (imports)
- [[web-interface/src/postgres_browser/sql_contracts.go.md|sql_contracts.go]] (imports)
- [[web-interface/src/router/ecosystem_routes_test.go.md|ecosystem_routes_test.go]] (imports)
- [[web-interface/src/router/mindmap_routes.go.md|mindmap_routes.go]] (imports)
- [[web-interface/src/server/gateway.go.md|gateway.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
