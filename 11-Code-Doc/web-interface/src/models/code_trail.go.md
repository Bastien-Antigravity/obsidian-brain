---
source: web-interface/src/models/code_trail.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T00:43:40.928293+00:00
---

# Mirror: code_trail.go

## 📝 Description
Automatically generated mirror for `web-interface/src/models/code_trail.go`.

> **Essential Process**:
> Defines Data Transfer Objects (DTOs) for explicit ecosystem technical connectors, Sourcetrail 3-lane code trail graphs, Doxygen API/type/method documentation, RAG alignment/drift snapshots, and cross-referenced source navigation powering Developer / Architect Mode in /MindMap.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[web-interface/src/graph/code_inspector.go.md|code_inspector.go]] (imports)
- [[web-interface/src/graph/code_parsers.go.md|code_parsers.go]] (imports)
- [[web-interface/src/graph/code_trail.go.md|code_trail.go]] (imports)
- [[web-interface/src/graph/code_trail_test.go.md|code_trail_test.go]] (imports)
- [[web-interface/src/graph/doxygen_parser.go.md|doxygen_parser.go]] (imports)
- [[web-interface/src/graph/dynamic_discovery.go.md|dynamic_discovery.go]] (imports)
- [[web-interface/src/models/code_trail.go.md|CodeTrailResponse]] (struct: belongs_to) — *CodeTrailResponse is returned by GET /api/v1/ecosystem/code-trail for Developer / Architect Mode.*
- [[web-interface/src/models/code_trail.go.md|ConnectorSpec]] (struct: belongs_to) — *high-level concepts to its Vault specification, raw wire IDL, and implementing code.*
- [[web-interface/src/models/code_trail.go.md|ConnectorsCatalogResponse]] (struct: belongs_to) — *ConnectorsCatalogResponse is returned by GET /api/v1/ecosystem/connectors.*
- [[web-interface/src/models/code_trail.go.md|DoxygenAlignedDoc]] (struct: belongs_to) — *DoxygenAlignedDoc captures an aligned Obsidian Vault document and its RAG drift posture.*
- [[web-interface/src/models/code_trail.go.md|DoxygenContractDoc]] (struct: belongs_to) — *DoxygenContractDoc captures an authoritative wire contract linked to a repository or service.*
- [[web-interface/src/models/code_trail.go.md|DoxygenFieldDoc]] (struct: belongs_to) — *DoxygenFieldDoc documents a struct/class field or member attribute.*
- [[web-interface/src/models/code_trail.go.md|DoxygenFuncDoc]] (struct: belongs_to) — *DoxygenFuncDoc documents a function, method, or RPC operation with full API metadata.*
- [[web-interface/src/models/code_trail.go.md|DoxygenTypeDoc]] (struct: belongs_to) — *DoxygenTypeDoc documents a struct, interface, class, trait, or enum alongside its fields and bound methods.*
- [[web-interface/src/models/code_trail.go.md|RAGRepoSourceSnapshot]] (struct: belongs_to) — *from 09-RAG-Engine / obsidiandb without needing local host repository bind mounts.*
- [[web-interface/src/models/code_trail.go.md|RAGTrailSnapshot]] (struct: belongs_to) — *RAGTrailSnapshot transfers read-only RAG graph edges, symbol definitions, and alignment drift links across the provid...*
- [[web-interface/src/models/code_trail.go.md|SourcetrailEdge]] (struct: belongs_to) — *SourcetrailEdge represents a typed directed edge between Sourcetrail nodes.*
- [[web-interface/src/models/code_trail.go.md|SourcetrailJumpTarget]] (struct: belongs_to) — *SourcetrailJumpTarget maps an identifier token in cross-referenced source code to its Sourcetrail focus target.*
- [[web-interface/src/models/code_trail.go.md|SourcetrailMember]] (struct: belongs_to) — *SourcetrailMember represents a struct field, interface method, class member, or function inside a center node.*
- [[web-interface/src/models/code_trail.go.md|SourcetrailNode]] (struct: belongs_to) — *SourcetrailNode represents a positioned lane node in the 3-lane Sourcetrail graph.*
- [[web-interface/src/postgres_browser/mcd.go.md|mcd.go]] (imports)
- [[web-interface/src/postgres_browser/rag_graph.go.md|rag_graph.go]] (imports)
- [[web-interface/src/router/ecosystem_routes.go.md|ecosystem_routes.go]] (imports)
- [[web-interface/src/router/ecosystem_routes_test.go.md|ecosystem_routes_test.go]] (imports)
- [[web-interface/src/router/mindmap_lenses.go.md|mindmap_lenses.go]] (imports)
- [[web-interface/src/router/mindmap_routes.go.md|mindmap_routes.go]] (imports)
- [[web-interface/src/server/gateway.go.md|gateway.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
