

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py`.

> **Essential Process**:
> Specialized parser for Go files using Tree-sitter. Extracts structs, interfaces, functions, methods, packages imports, and references.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|GoParser]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|MonkeyLanguage]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|MonkeyParser]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|__getattr__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|__getstate__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|__new__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|__setattr__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|__setstate__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|_derive_default_alias]] (function: belongs_to) — *Derives the default Go package identifier from an import path (handling /vN suffixes).*
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|_init_tree_sitter]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|_match_go_package_nodes]] (function: belongs_to) — *Returns all Go file node IDs belonging to the first matching package directory.*
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|_resolve_go_import]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|_resolve_go_import_targets]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|_resolve_ref]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|_walk_definitions]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|_walk_references]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|parse_definitions]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|parse_references]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/code_engine/parsers/go_parser.py.md|set_language]] (function: belongs_to)
<!-- SYNC:END -->
