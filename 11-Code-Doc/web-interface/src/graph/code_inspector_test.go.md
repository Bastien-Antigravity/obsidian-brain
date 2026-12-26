---
source: web-interface/src/graph/code_inspector_test.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-25T22:31:46.084063+00:00
---

# Mirror: code_inspector_test.go

## 📝 Description
Automatically generated mirror for `web-interface/src/graph/code_inspector_test.go`.

> **Essential Process**:
> Zone 1 standalone unit tests for sandboxed polyglot code/symbol introspection (InspectRepositoryCode) and Obsidian vault zone document listing (ListVaultZoneDocs), covering Go/Python/Rust/JS AST extraction, Triple-Block DATA FLOW Mermaid synthesis, secret-file filtering, and adversarial traversal.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/graph/code_inspector.go.md|InspectRepositoryCode]] (function: calls) — *InspectRepositoryCode inspects a workspace repository at repo, file, or symbol zoom depth.*
- [[web-interface/src/graph/code_inspector.go.md|code_inspector.go]] (same_package)
- [[web-interface/src/graph/vault_doc.go.md|ListVaultZoneDocs]] (function: calls) — *with strict symlink confinement inside the resolved vault root.*
- [[web-interface/src/graph/vault_doc.go.md|vault_doc.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/src/graph/code_inspector_test.go.md|TestInspectRepositoryCode_PolyglotZoomAndSecurityGuards]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector_test.go.md|TestListVaultZoneDocs_ListsSubfoldersAndBlocksTraversal]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
