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

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/logclient/log_service.pb.go.md|x]] (struct: calls)
- [[web-interface/web/pages/02-Ecosystem-Discovery/01-EcosystemGraph.html.md|#cy (div)]] (element: calls)
- [[web-interface/web/static/js/cose-base.js.md|CoSEConstants]] (function: calls)
- [[web-interface/web/static/js/cose-base.js.md|CoSELayout]] (function: calls)
- [[web-interface/web/static/js/cose-base.js.md|CoSENode]] (function: calls)
- [[web-interface/web/static/js/cose-base.js.md|cose-base.js]] (same_package)
- [[web-interface/web/static/lib/prism/prism.js.md|c]] (function: calls)
- [[web-interface/web/static/lib/prism/prism.js.md|i]] (function: calls)
- [[web-interface/web/static/lib/prism/prism.js.md|l]] (function: calls)
- [[web-interface/web/static/lib/prism/prism.js.md|o]] (function: calls)
- [[web-interface/web/static/lib/prism/prism.js.md|s]] (function: calls)

### 🔌 Consumers (Inbound)
- [[web-interface/web/static/js/cytoscape-cose-bilkent.js.md|_CoSELayout]] (function: belongs_to)
- [[web-interface/web/static/js/cytoscape-cose-bilkent.js.md|__webpack_require__]] (function: belongs_to)
- [[web-interface/web/static/js/cytoscape-cose-bilkent.js.md|extend]] (function: belongs_to)
- [[web-interface/web/static/lib/prism/prism.js.md|prism.js]] (calls)
<!-- SYNC:END -->
