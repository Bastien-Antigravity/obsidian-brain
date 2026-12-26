

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/web/static/mfe.js`.

> **Essential Process**:
> OpenMFE web component for 09-RAG-Engine (<obsidian-brain-mfe>), providing RAG index & ecosystem graph statistics, semantic search with Vault Drawer and Graph locator actions, the full Unified Codebase & Knowledge Mapper, authoritative AppConfig runtime endpoints, live SSE graph reload streaming, and dynamic OpenMFE exchange contracts.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.appendTerminalLine]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.bindEvents]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.cacheDom]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.closeSSE]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.destroyResizeObserver]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.destroyVisualizer]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.loadContracts]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.onMount]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.onUnmount]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.openVisualizerInMode]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderConfigView]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderReloadView]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderSearchView]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderStatsView]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderVisualizerView]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.render]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.resolveStaticBases]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.switchTab]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|Alias]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|MFE_SCRIPT_SRC]] (constant: belongs_to) — *use strict';*
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.appendTerminalLine]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.bindEvents]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.cacheDom]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.closeSSE]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.destroyResizeObserver]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.destroyVisualizer]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.loadContracts]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.onMount]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.onUnmount]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.openVisualizerInMode]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderConfigView]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderReloadView]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderSearchView]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderStatsView]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.renderVisualizerView]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.render]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.resolveStaticBases]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE.switchTab]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|ObsidianBrainMFE]] (class: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|executeSearch]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|loadScript]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|loadStylesheet]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/mfe.js.md|setVal]] (function: belongs_to)
<!-- SYNC:END -->
