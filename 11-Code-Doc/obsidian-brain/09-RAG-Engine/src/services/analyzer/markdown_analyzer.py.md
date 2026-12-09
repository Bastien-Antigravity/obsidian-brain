

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/analyzer/markdown_analyzer.py`.

> **Essential Process**:
> Markdown-specific analyzer for the RAG system. Splits Markdown documents into fence-aware hierarchical header sections and enforces a configurable token budget with line overlap so chunks fit cleanly within embedding and Cross-Encoder reranker limits while preserving exact start_line and end_line spans. Boundary failure policy: Fail-Safe YAML frontmatter parse (DEBUG log on malformed YAML).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/analyzer.py.md|Analyzer]] (class: calls)
- [[obsidian-brain/09-RAG-Engine/src/interfaces/analyzer.py.md|analyzer.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/config/db_config.py.md|get]] (function: calls)
- [[obsidian-brain/09-RAG-Engine/src/services/config/db_config.py.md|set]] (function: calls)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|rag_facade.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/facade/rag_facade.py.md|rag_facade.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/markdown_analyzer.py.md|MarkdownAnalyzer]] (class: belongs_to) — *Fence-aware, token-bounded hierarchical header chunker for Markdown.*
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/markdown_analyzer.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/markdown_analyzer.py.md|analyze]] (function: belongs_to) — *Analyzes Markdown files into fence-aware, token-bounded header chunks.*
<!-- SYNC:END -->
