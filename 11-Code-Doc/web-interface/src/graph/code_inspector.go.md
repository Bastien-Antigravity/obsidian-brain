---
source: web-interface/src/graph/code_inspector.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-25T22:31:44.560336+00:00
---

# Mirror: code_inspector.go

## 📝 Description
Automatically generated mirror for `web-interface/src/graph/code_inspector.go`.

> **Essential Process**:
> Provides read-only, symlink-confined polyglot repository, source file, and function/type symbol introspection powering the Milanote Ecosystem Mind Map deep-zoom workflow (Concept -> Service/Repo -> SoC Layer -> File -> Function). Failure Policy: Fail-Closed ("forbidden") on path traversal, symlink escapes, binary files, and secret/key artifacts; degrade cleanly to 11-Code-Doc mirrors when live sibling repositories are not mounted.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/models/mindmap.go.md|mindmap.go]] (imports)

### 🔌 Consumers (Inbound)
- [[web-interface/src/graph/code_inspector.go.md|InspectRepositoryCode]] (function: belongs_to) — *InspectRepositoryCode inspects a workspace repository at repo, file, or symbol zoom depth.*
- [[web-interface/src/graph/code_inspector.go.md|ResolveWorkspaceRepo]] (function: belongs_to) — *ResolveWorkspaceRepo resolves a repository slug inside approved workspace or vault roots.*
- [[web-interface/src/graph/code_inspector.go.md|buildDataFlowMermaid]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|buildFileOrSymbolZoom]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|buildRepoOverview]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|buildRepoSoCMermaid]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|canonicalRepoCandidates]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|classifySoCLayer]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|detectCodeLanguage]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractCPPSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractFileImports]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractFileSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractGoSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractIDLSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractJSSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractPrecedingComment]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractPythonDocstring]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractPythonSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractRepoMission]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractRustSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractSQLSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|extractTripleBlockHeader]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|findBraceBlockEnd]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|findCodeWorkspaceRoot]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|findPythonBlockEnd]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|findRelatedSymbols]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|firstSentence]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|formatASTExpr]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|formatGoFuncSignature]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|inspectCodeDocMirror]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|isBinaryBytes]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|isBlockedDirName]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|isBlockedSourcePath]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|matchSymbol]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|maxCodeInspectFileBytes]] (constant: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|maxCodeRepoFiles]] (constant: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|maxFileSourceLines]] (constant: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|maxInt]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector.go.md|truncateSummary]] (function: belongs_to)
- [[web-interface/src/graph/code_inspector_test.go.md|code_inspector_test.go]] (calls)
- [[web-interface/src/graph/code_inspector_test.go.md|code_inspector_test.go]] (same_package)
- [[web-interface/src/router/mindmap_routes.go.md|mindmap_routes.go]] (calls)
- [[web-interface/src/router/mindmap_routes.go.md|mindmap_routes.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
