---
microservice: 08-Squad-Agent
type: note
status: active
tags:
- '#service/08-Squad-Agent'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `web-interface/src/mfe/registry.go`.

> **Essential Process**:
> Manages dynamic Micro-Frontend (OpenMFE) service registration and cataloging. Enforces ecosystem layer taxonomy (L1 Core, L2 Domain, L3 Secure), priority ordering, URL/tag deduplication, and allowed public host whitelisting.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: defines_method) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/mfe/registry.go.md|Registry.List]] (method: defines_method) — *Sorted deterministically by Layer, Priority, Category, NavTitle, Name, and RegisteredAt.*
- [[web-interface/src/mfe/registry.go.md|Registry.RegisterExtended]] (method: defines_method) — *RegisterExtended registers a microservice with full extended metadata fields.*
- [[web-interface/src/mfe/registry.go.md|Registry.Register]] (method: defines_method) — *Register adds or updates a microfrontend service in the registry with automatic deduplication.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetAccessHooks]] (method: defines_method) — *SetAccessHooks wires optional zero-leakage per-request service visibility filtering and ETag scoping.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetAllowedPublicHost]] (method: defines_method) — *(such as local.web_interface.public_url) so MFE script URLs served from that host are permitted.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetAppConfig]] (method: defines_method) — *SetAppConfig stores the active AppConfig reference for dynamic capability and mode enrichment.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetOnRegisteredHook]] (method: defines_method) — *SetOnRegisteredHook registers a callback invoked whenever a service spec is registered.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetStrictMFEAllowlist]] (method: defines_method) — *SetStrictMFEAllowlist toggles strict SSRF allowlist enforcement for absolute MFE script URLs.*
- [[web-interface/src/mfe/registry.go.md|Registry.Unregister]] (method: defines_method) — *Unregister removes a service from the registry by name or tag, persisting changes immediately.*
- [[web-interface/src/mfe/registry.go.md|Registry.getAccessHooks]] (method: defines_method)
- [[web-interface/src/mfe/registry.go.md|Registry.getAllowedPublicHosts]] (method: defines_method)
- [[web-interface/src/mfe/registry.go.md|Registry.isStrictAllowlist]] (method: defines_method)
- [[web-interface/src/mfe/registry.go.md|Registry.setAllowedPublicHostLocked]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[web-interface/src/mfe/handlers.go.md|handlers.go]] (calls)
- [[web-interface/src/mfe/handlers.go.md|handlers.go]] (same_package)
- [[web-interface/src/mfe/registry.go.md|NewRegistry]] (function: belongs_to) — *NewRegistry instantiates a new Registry, loading existing services from disk.*
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: belongs_to) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/mfe/registry.go.md|Registry.List]] (method: belongs_to) — *Sorted deterministically by Layer, Priority, Category, NavTitle, Name, and RegisteredAt.*
- [[web-interface/src/mfe/registry.go.md|Registry.RegisterExtended]] (method: belongs_to) — *RegisterExtended registers a microservice with full extended metadata fields.*
- [[web-interface/src/mfe/registry.go.md|Registry.Register]] (method: belongs_to) — *Register adds or updates a microfrontend service in the registry with automatic deduplication.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetAccessHooks]] (method: belongs_to) — *SetAccessHooks wires optional zero-leakage per-request service visibility filtering and ETag scoping.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetAllowedPublicHost]] (method: belongs_to) — *(such as local.web_interface.public_url) so MFE script URLs served from that host are permitted.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetAppConfig]] (method: belongs_to) — *SetAppConfig stores the active AppConfig reference for dynamic capability and mode enrichment.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetOnRegisteredHook]] (method: belongs_to) — *SetOnRegisteredHook registers a callback invoked whenever a service spec is registered.*
- [[web-interface/src/mfe/registry.go.md|Registry.SetStrictMFEAllowlist]] (method: belongs_to) — *SetStrictMFEAllowlist toggles strict SSRF allowlist enforcement for absolute MFE script URLs.*
- [[web-interface/src/mfe/registry.go.md|Registry.Unregister]] (method: belongs_to) — *Unregister removes a service from the registry by name or tag, persisting changes immediately.*
- [[web-interface/src/mfe/registry.go.md|Registry.getAccessHooks]] (method: belongs_to)
- [[web-interface/src/mfe/registry.go.md|Registry.getAllowedPublicHosts]] (method: belongs_to)
- [[web-interface/src/mfe/registry.go.md|Registry.isStrictAllowlist]] (method: belongs_to)
- [[web-interface/src/mfe/registry.go.md|Registry.setAllowedPublicHostLocked]] (method: belongs_to)
- [[web-interface/src/mfe/registry.go.md|Registry]] (struct: belongs_to) — *Registry manages the registration and listing of microfrontend services.*
- [[web-interface/src/mfe/registry.go.md|Registry]] (struct: defines_method) — *Registry manages the registration and listing of microfrontend services.*
- [[web-interface/src/mfe/registry.go.md|ResolveRegistryPath]] (function: belongs_to) — *local.web_interface.mfe_registry_path, falling back to mfe_services.json when unset.*
- [[web-interface/src/mfe/registry.go.md|extractAllowedHost]] (function: belongs_to)
- [[web-interface/src/renderer/renderer.go.md|renderer.go]] (calls)
<!-- SYNC:END -->
