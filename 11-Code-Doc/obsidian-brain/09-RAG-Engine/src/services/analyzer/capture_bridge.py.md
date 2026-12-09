

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/analyzer/capture_bridge.py`.

> **Essential Process**:
> Helper bridge to capture CodeEngine AST definitions as token-bounded RAG chunks with exact structural start_line and end_line spans. Replaces fixed 50-line slicing with AST/block-end boundary detection, signature-preserving sub-chunking for oversized symbols, and full parent body retention for drift alignment. Boundary failure policy: Fail-Safe AST parse (falls back to structural indentation/brace scan).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/capture_bridge.py.md|RAGCaptureBridge]] (class: belongs_to) — *Helper to capture CodeEngine definitions as boundary-accurate RAG chunks.*
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/capture_bridge.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/capture_bridge.py.md|_extract_segment]] (function: belongs_to) — *Extracts source code lines between start_line and end_line inclusive.*
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/capture_bridge.py.md|add_edge]] (function: belongs_to) — *Edges are ignored for basic RAG chunking.*
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/capture_bridge.py.md|add_node]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/capture_bridge.py.md|register_symbol]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/code_analyzer.py.md|code_analyzer.py]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/code_analyzer.py.md|code_analyzer.py]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/services/analyzer/code_analyzer.py.md|code_analyzer.py]] (same_package)
<!-- SYNC:END -->
