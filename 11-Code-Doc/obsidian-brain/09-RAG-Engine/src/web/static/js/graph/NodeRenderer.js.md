

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js`.

> **Essential Process**:
> Renders architectural 2D Canvas shapes (service pill cards, document badges, contract diamonds, type squares, callable circles) with spotlight dimming and lazy Three.js 3D node objects without loading Three.js in 2D mode.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawCircleNode]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawDiamond]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawDocumentCard]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawFileRect]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawServicePill]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawSubLabel]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawTypeSquare]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._ensureRoundRect]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.create3DObject]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.createLabelSprite]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.disposeCache]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.draw2DNode]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.draw2DPointerArea]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.isWebGLAvailable]] (method: defines_method)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.setThree]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/CodebaseVisualizer.js.md|CodebaseVisualizer.js]] (calls)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/GraphManager.js.md|GraphManager.js]] (imports)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawCircleNode]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawDiamond]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawDocumentCard]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawFileRect]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawServicePill]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawSubLabel]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._drawTypeSquare]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer._ensureRoundRect]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.create3DObject]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.createLabelSprite]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.disposeCache]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.draw2DNode]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.draw2DPointerArea]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.isWebGLAvailable]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer.setThree]] (method: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/web/static/js/graph/NodeRenderer.js.md|NodeRenderer]] (class: defines_method)
<!-- SYNC:END -->
