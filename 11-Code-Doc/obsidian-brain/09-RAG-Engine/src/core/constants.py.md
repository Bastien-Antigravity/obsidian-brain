

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/core/constants.py`.

> **Essential Process**:
> Shared constants and configuration anchors for the 09-RAG-Engine module. Provides the single source of truth for workspace path resolution, firewall exclusion rules, supported file extensions, and the access control matrix.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/main.py.md|main.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|canonicalize_fs_path]] (function: belongs_to) — *Resolves symlinks and normalizes directory entry casing on case-insensitive filesystems (cold path).*
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|has_meaningful_codedoc_notes]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|is_go_source_pkg_dir]] (function: belongs_to) — *Returns True when dir_name is a Go source 'pkg' directory nested directly under 'go/'.*
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|is_go_source_pkg_segment]] (function: belongs_to) — *Permits idiomatic Go library source trees ('.../go/pkg/...') while blocking GOPATH 'pkg/mod' caches.*
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|is_path_excluded]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|is_subpath_of_root]] (function: belongs_to) — *Returns True when target resolves inside root (case-canonical on APFS/NTFS, strict inode check on Linux).*
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|resolve_relative_to_root]] (function: belongs_to) — *Returns target relative to root with O(1) fast path and inode-verified case-insensitive fallback.*
- [[obsidian-brain/09-RAG-Engine/src/core/workspace_registry.py.md|workspace_registry.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|rag_facade.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|doc_drift_tools.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/mcp/doc_drift_tools.py.md|doc_drift_tools.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/mcp/fastmcp.py.md|fastmcp.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/mcp/tools.py.md|tools.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|file_watcher.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/utils/pg_pool.py.md|pg_pool.py]] (imports)
<!-- SYNC:END -->
