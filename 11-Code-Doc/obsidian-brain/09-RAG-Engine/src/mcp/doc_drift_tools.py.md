---
source: obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:56:03.287802
---

# Mirror: doc_drift_tools.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py`.

> **Essential Process**:
> Documentation alignment, drift detection, link registration, audit, and 11-Code-Doc mirror synchronization MCP tools for the Obsidian Brain RAG Engine.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|constants.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|is_subpath_of_root]] (function: calls) — *Returns True when target resolves inside root (case-canonical on APFS/NTFS, strict inode check on Linux).*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|audit_documentation]] (function: belongs_to) — *Perform a system-wide audit to find all broken links (orphans).*
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|check_documentation_drift]] (function: belongs_to) — *Check if docs linked to a code chunk are out of sync.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|list_drifted_documents]] (function: belongs_to) — *Lists all documentation markdown files that have drifted (become out-of-sync) with the active codebase.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|register_documentation_link]] (function: belongs_to) — *Registers a link between a code chunk and a doc note.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|resolve_documentation_drift]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|suggest_doc_rewrite]] (function: belongs_to) — *Generate a self-healing prompt for the AI to rewrite drifted documentation.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|sync_code_doc]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
