

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py`.

> **Essential Process**:
> Background file system watcher that monitors all registered workspaces for changes and triggers re-indexing. Ensures the RAG index remains synchronized across primary and domain workspace roots.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|canonicalize_fs_path]] (function: calls) — *Resolves symlinks and normalizes directory entry casing on case-insensitive filesystems (cold path).*
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|constants.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|has_meaningful_codedoc_notes]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|is_go_source_pkg_segment]] (function: calls) — *Permits idiomatic Go library source trees ('.../go/pkg/...') while blocking GOPATH 'pkg/mod' caches.*
- [[obsidian-brain/09-RAG-Engine/src/core/constants.py.md|resolve_relative_to_root]] (function: calls) — *Returns target relative to root with O(1) fast path and inode-verified case-insensitive fallback.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|UnifiedWatcher]] (class: belongs_to) — *Observer-based file watcher that monitors all registered workspaces.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|_accepts_brain_id]] (function: belongs_to) — *Checks whether a callback explicitly declares a 'brain_id' keyword parameter.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|_codedoc_file_has_notes]] (function: belongs_to) — *Checks whether an 11-Code-Doc mirror file has manual Implementation Details notes.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|_debounced_runner]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|_handle_delete_event]] (function: belongs_to) — *Filters and dispatches file deletion events to the delete callback.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|_handle_event]] (function: belongs_to) — *Filters and dispatches file system events to the callback with 500ms debouncing.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|_invoke_sync_callback]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|_resolve_event_context]] (function: belongs_to) — *Resolves owning brain_id and workspace-relative path parts for a filesystem event.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|is_codedoc_suppressed]] (function: belongs_to) — *Returns True while 11-Code-Doc filesystem event suppression is active.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|is_paused]] (function: belongs_to) — *Returns True while file event processing is paused.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|on_created]] (function: belongs_to) — *Triggered when a file is created.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|on_deleted]] (function: belongs_to) — *Triggered when a file is deleted.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|on_modified]] (function: belongs_to) — *Triggered when a file is modified.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|on_moved]] (function: belongs_to) — *Triggered when a file is moved or renamed.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|pause]] (function: belongs_to) — *Pauses processing of file events (e.g. during bulk indexing).*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|resume]] (function: belongs_to) — *Resumes processing of file events.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|resume_codedoc_events]] (function: belongs_to) — *Decrements active-sync suppression refcount for 11-Code-Doc filesystem events.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|start]] (function: belongs_to) — *Starts the background file watch loop across all registered workspaces.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|stop]] (function: belongs_to) — *Stops the background file watch loop.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|suppress_codedoc_events]] (function: belongs_to) — *Increments active-sync suppression refcount for 11-Code-Doc filesystem events.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|unwatch_workspace]] (function: belongs_to) — *Detaches the watchdog observer for a domain workspace.*
- [[obsidian-brain/09-RAG-Engine/src/services/watcher/file_watcher.py.md|watch_workspace]] (function: belongs_to) — *Schedules a recursive watchdog observer on the given workspace root.*
<!-- SYNC:END -->
