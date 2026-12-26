---
source: web-interface/src/graph/vault_doc.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-25T22:31:44.688057+00:00
---

# Mirror: vault_doc.go

## 📝 Description
Automatically generated mirror for `web-interface/src/graph/vault_doc.go`.

> **Essential Process**:
> Reads authoritative Markdown documents and AI Squad persona definitions directly from the mounted Obsidian brain vault with strict path-traversal sandboxing. Extracts YAML frontmatter, headings, Mermaid blocks, and wikilinks. Failure Policy: Fail-Closed on traversal attempts ("forbidden"), return typed "not found" errors on missing notes, and degrade cleanly when vault is absent.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/models/mindmap.go.md|mindmap.go]] (imports)

### 🔌 Consumers (Inbound)
- [[web-interface/src/graph/code_inspector_test.go.md|code_inspector_test.go]] (calls)
- [[web-interface/src/graph/code_inspector_test.go.md|code_inspector_test.go]] (same_package)
- [[web-interface/src/graph/vault_doc.go.md|ListSquadPersonas]] (function: belongs_to) — *ListSquadPersonas dynamically discovers AI Squad personas from 07-Core-KMS/Role-Prompts.*
- [[web-interface/src/graph/vault_doc.go.md|ListVaultZoneDocs]] (function: belongs_to) — *with strict symlink confinement inside the resolved vault root.*
- [[web-interface/src/graph/vault_doc.go.md|ReadVaultDoc]] (function: belongs_to) — *ReadVaultDoc safely loads and parses a markdown document from the target vault.*
- [[web-interface/src/graph/vault_doc.go.md|ResolveBrainVaultPath]] (function: belongs_to) — *ResolveBrainVaultPath resolves the filesystem directory for the target brain ID.*
- [[web-interface/src/graph/vault_doc.go.md|SquadPersonaInfo]] (struct: belongs_to) — *SquadPersonaInfo describes a single AI Squad persona discovered in the vault.*
- [[web-interface/src/graph/vault_doc.go.md|VaultDocResponse]] (struct: belongs_to) — *VaultDocResponse encapsulates a parsed Obsidian vault markdown document.*
- [[web-interface/src/graph/vault_doc.go.md|classifySquadPersona]] (function: belongs_to)
- [[web-interface/src/graph/vault_doc.go.md|docFrontmatter]] (struct: belongs_to)
- [[web-interface/src/graph/vault_doc.go.md|extractPersonaObjective]] (function: belongs_to)
- [[web-interface/src/graph/vault_doc.go.md|locateVaultMarkdownFile]] (function: belongs_to)
- [[web-interface/src/graph/vault_doc.go.md|parseVaultDocument]] (function: belongs_to)
- [[web-interface/src/graph/vault_parser_test.go.md|vault_parser_test.go]] (calls)
- [[web-interface/src/graph/vault_parser_test.go.md|vault_parser_test.go]] (same_package)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (calls)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (imports)
- [[web-interface/src/router/mindmap_routes.go.md|mindmap_routes.go]] (calls)
- [[web-interface/src/router/mindmap_routes.go.md|mindmap_routes.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
