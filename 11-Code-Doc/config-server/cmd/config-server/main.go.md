---
microservice: config-server
type: note
status: active
tags:
- '#service/config-server'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `config-server/cmd/config-server/main.go`.

> **Essential Process**:
> Boots and initializes the config-server microservice, establishing dynamic capabilities discovery and REST management ports.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/grpc_control/grpc_service.go.md|NewGRPCService]] (function: calls) — *NewGRPCService creates a new GRPCService instance*
- [[config-server/src/grpc_control/service.go.md|service.go]] (imports)
- [[config-server/src/rest/contracts.go.md|BuildExchangeContracts]] (function: calls) — *BuildExchangeContracts constructs the exhaustive contract catalog from live config-server sources.*
- [[config-server/src/rest/mfe.js.md|mfe.js]] (imports)
- [[config-server/src/rest/rest_handler.go.md|NewRESTHandler]] (function: calls) — *NewRESTHandler creates a new RESTHandler instance*
- [[config-server/src/rest/rest_handler.go.md|RESTHandler.SetAppConfig]] (method: calls) — *SetAppConfig attaches the ecosystem AppConfig for live endpoint resolution in /api/v1/contracts.*
- [[config-server/src/rest/rest_handler.go.md|RESTHandler.StartServer]] (method: calls) — *StartServer starts a HTTP server for the REST API on the specified address (e.g. "127.0.0.1:3308" or ":3308").*
- [[config-server/src/server/controller.go.md|Server.ListConfig]] (method: calls) — *ListConfig returns the full current configuration state, merging static base configurations with dynamic overrides.*
- [[config-server/src/server/controller.go.md|controller.go]] (imports)
- [[config-server/src/server/server.go.md|NewServer]] (function: calls) — *NewServer creates a new Config Server.*
- [[config-server/src/server/server.go.md|Server.SetOnUpdate]] (method: calls) — *SetOnUpdate atomically registers the callback invoked when configuration state changes.*
- [[config-server/src/store/persistence.go.md|NewPersistenceManager]] (function: calls) — *NewPersistenceManager creates a new manager for the given file path.*
- [[config-server/src/store/persistence.go.md|PersistenceManager.LoadWithVersion]] (method: calls) — *Backward-compatible with legacy flat ConfigMap JSON files (returns version 0).*
- [[config-server/src/store/persistence.go.md|PersistenceManager.SaveWithVersion]] (method: calls) — *SaveWithVersion writes the given ConfigMap (and optional version > 0) atomically to disk.*
- [[config-server/src/store/persistence.go.md|persistence.go]] (imports)
- [[config-server/src/store/store.go.md|NewStore]] (function: calls) — *NewStore initializes a new Store with an empty config.*
- [[config-server/src/store/store.go.md|Store.GetWithVersion]] (method: calls) — *Callers MUST treat the returned map as immutable.*
- [[config-server/src/store/store.go.md|Store.ReplaceWithVersion]] (method: calls) — *otherwise it increments by 1.*
- [[config-server/src/telegram/manager.go.md|SetupTelegram]] (function: calls) — *SetupTelegram initializes the Tele-Remote client, binds dynamic updates, and registers with Lifecycle Manager.*
- [[config-server/src/telegram/manager_test.go.md|manager_test.go]] (imports)
- [[config-server/src/telegram/manager_test.go.md|mockLogger.Critical]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockLogger.Error]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockLogger.Info]] (method: calls)
- [[config-server/src/telegram/manager_test.go.md|mockLogger.Warning]] (method: calls)

### 🔌 Consumers (Inbound)
- [[config-server/cmd/config-server/main.go.md|main]] (function: belongs_to)
<!-- SYNC:END -->
