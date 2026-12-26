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
Automatically generated mirror for `web-interface/cmd/web-interface/main.go`.

> **Essential Process**:
> Minimal cold-path entrypoint for web-interface: bootstraps AppConfig and logger, initializes the OpenMFE registry and SCS session manager, constructs the split HTTP gateway handler, wires Tele-Remote and cleanup hooks, and awaits shutdown. Failure Policy: Fail-Fast exit code 1 on missing bootstrap config/logger or listen address.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/mfe/handlers.go.md|handlers.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|NewRegistry]] (function: calls) — *NewRegistry instantiates a new Registry, loading existing services from disk.*
- [[web-interface/src/mfe/registry.go.md|Registry.Register]] (method: calls) — *Register adds or updates a microfrontend service in the registry with automatic deduplication.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetAllowedPublicHost]] (method: calls) — *(such as local.web_interface.public_url) so MFE script URLs served from that host are permitted.*
- [[web-interface/src/mfe/registry.go.md|ResolveRegistryPath]] (function: calls) — *local.web_interface.mfe_registry_path, falling back to mfe_services.json when unset.*
- [[web-interface/src/mfe/registry.go.md|registry.go]] (imports)
- [[web-interface/src/postgres_browser/explorer.go.md|explorer.go]] (imports)
- [[web-interface/src/postgres_browser/handler.go.md|handler.go]] (imports)
- [[web-interface/src/postgres_browser/query_runner.go.md|query_runner.go]] (imports)
- [[web-interface/src/router/auth_routes.go.md|auth_routes.go]] (imports)
- [[web-interface/src/router/autodiscovery.go.md|autodiscovery.go]] (imports)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (imports)
- [[web-interface/src/router/mcp_brain_routes.go.md|mcp_brain_routes.go]] (imports)
- [[web-interface/src/router/system_routes.go.md|system_routes.go]] (imports)

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/main.go.md|main]] (function: belongs_to)
<!-- SYNC:END -->
