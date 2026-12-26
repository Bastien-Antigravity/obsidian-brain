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
Automatically generated mirror for `web-interface/src/router/static.go`.

> **Essential Process**:
> Registers and serves the core static HTML page templates for the web-interface dashboard (Home, Login, PostgresBrowser, Standalone Demos). General static pages and documentation articles are automatically handled by `autodiscovery.go`.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[web-interface/src/router/router.go.md|router.go]] (calls)
- [[web-interface/src/router/router.go.md|router.go]] (same_package)
- [[web-interface/src/router/static.go.md|registerStaticRoutes]] (function: belongs_to) — *registerStaticRoutes binds core system endpoints (Login, Home, PostgresBrowser, Frameless Demos).*
<!-- SYNC:END -->
