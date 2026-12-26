---
microservice: web-interface
type: note
status: active
tags:
- '#service/web-interface'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `web-interface/src/renderer/renderer.go`.

> **Essential Process**:
> Renders page templates dynamically, embedding CSRF tokens, user session state, dynamic host-resolved base URLs, WebSocket endpoints, and auto-discovered navigation categories for the sidebar.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[web-interface/src/renderer/renderer.go.md|PageData]] (struct: belongs_to) — *PageData wraps page-specific data with global site config and auth state for templates.*
- [[web-interface/src/renderer/renderer.go.md|RenderPageWithCustomTitle]] (function: belongs_to) — *RenderPageWithCustomTitle renders a page with optional custom title, subtitle, and navigation categories.*
- [[web-interface/src/renderer/renderer.go.md|RenderPageWithMetadata]] (function: belongs_to) — *RenderPageWithMetadata renders a page with category, title, subtitle, icon, and navigation categories.*
- [[web-interface/src/renderer/renderer.go.md|RenderPage]] (function: belongs_to) — *RenderPage parses templates and executes them using context-resolved configuration parameters.*
- [[web-interface/src/renderer/renderer.go.md|cachedTemplateEntry]] (struct: belongs_to)
- [[web-interface/src/renderer/renderer.go.md|deriveDynamicTitle]] (function: belongs_to) — *deriveDynamicTitle generates a readable title and subtitle dynamically from page template name.*
- [[web-interface/src/renderer/renderer.go.md|loadOrParseTemplate]] (function: belongs_to)
- [[web-interface/src/renderer/renderer.go.md|resolveTemplateFilePathUncached]] (function: belongs_to)
- [[web-interface/src/renderer/renderer.go.md|resolveTemplateFilePath]] (function: belongs_to)
- [[web-interface/src/renderer/renderer_test.go.md|renderer_test.go]] (calls)
- [[web-interface/src/renderer/renderer_test.go.md|renderer_test.go]] (same_package)
- [[web-interface/src/router/autodiscovery.go.md|autodiscovery.go]] (calls)
- [[web-interface/src/router/autodiscovery.go.md|autodiscovery.go]] (imports)
- [[web-interface/src/router/ecosystem_routes_test.go.md|ecosystem_routes_test.go]] (imports)
<!-- SYNC:END -->
