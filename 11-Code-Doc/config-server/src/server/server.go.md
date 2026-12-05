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
Automatically generated mirror for `config-server/src/server/server.go`.

> **Essential Process**:
> Implements the central Config Server TCP network daemon, managing client mailboxes, broadcast channels, registry notifications, and background state saves.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/server/connection.go.md|Server.handleConnection]] (method: calls)
- [[config-server/src/server/connection.go.md|connection.go]] (same_package)
<<<<<<< HEAD
- [[config-server/src/server/controller.go.md|Server.BuildBaselineConfig]] (method: calls)
- [[config-server/src/server/controller.go.md|controller.go]] (same_package)
- [[config-server/src/server/server.go.md|Server.BroadcastConfig]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.BroadcastFullRefresh]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.GetActiveClients]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.GetClientNames]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.ReloadConfig]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.SaveSync]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.SetOnUpdate]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.Start]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.Stop]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.TriggerSave]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.addListener]] (method: defines_method)
=======
- [[config-server/src/server/controller.go.md|Server.BuildBaselineConfig]] (method: calls) — *underneath any overlay (store snapshot or persisted state).*
- [[config-server/src/server/controller.go.md|controller.go]] (same_package)
- [[config-server/src/server/server.go.md|Server.BroadcastConfig]] (method: defines_method) — *BroadcastConfig sends a delta/merge configuration update to all connected clients.*
- [[config-server/src/server/server.go.md|Server.BroadcastFullRefresh]] (method: defines_method) — *Used when keys are deleted or configuration is reloaded from disk so clients purge removed keys.*
- [[config-server/src/server/server.go.md|Server.GetActiveClients]] (method: defines_method) — *GetActiveClients returns the current number of connected clients lock-free.*
- [[config-server/src/server/server.go.md|Server.GetClientNames]] (method: defines_method) — *GetClientNames returns the names of all currently connected clients lock-free in sorted order.*
- [[config-server/src/server/server.go.md|Server.ReloadConfig]] (method: defines_method) — *re-merging AppConfig baseline capabilities before broadcasting a FULL_REFRESH.*
- [[config-server/src/server/server.go.md|Server.SaveSync]] (method: defines_method) — *SaveSync immediately commits the current store state and version to disk synchronously, clearing dirty status.*
- [[config-server/src/server/server.go.md|Server.SetOnUpdate]] (method: defines_method) — *SetOnUpdate atomically registers the callback invoked when configuration state changes.*
- [[config-server/src/server/server.go.md|Server.Start]] (method: defines_method) — *Start listens for incoming TCP connections.*
- [[config-server/src/server/server.go.md|Server.Stop]] (method: defines_method) — *Stop signals the server to shutdown and closes active client transports.*
- [[config-server/src/server/server.go.md|Server.TriggerSave]] (method: defines_method) — *TriggerSave marks the state as dirty to trigger background persistence.*
- [[config-server/src/server/server.go.md|Server.addListener]] (method: defines_method) — *addListener adds a client mailbox to the broadcast list via atomic pointer swap.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[config-server/src/server/server.go.md|Server.broadcastConfigLocked]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.broadcastConfigWithVersion]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.broadcastFullRefreshLocked]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.broadcastFullRefreshWithVersion]] (method: defines_method)
<<<<<<< HEAD
- [[config-server/src/server/server.go.md|Server.broadcastRegistry]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.broadcastUpdateLocked]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.broadcastUpdateWithVersion]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.broadcastUpdate]] (method: defines_method)
=======
- [[config-server/src/server/server.go.md|Server.broadcastRegistry]] (method: defines_method) — *broadcastRegistry builds and broadcasts the active client registry deterministically under s.broadcastMu.*
- [[config-server/src/server/server.go.md|Server.broadcastUpdateLocked]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.broadcastUpdateWithVersion]] (method: defines_method) — *broadcastUpdateWithVersion serializes mailbox enqueueing across concurrent mutators.*
- [[config-server/src/server/server.go.md|Server.broadcastUpdate]] (method: defines_method) — *broadcastUpdate sends configuration updates using the current store version.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[config-server/src/server/server.go.md|Server.flushDirtyOnce]] (method: defines_method)
- [[config-server/src/server/server.go.md|Server.persistenceWorker]] (method: defines_method) — *persistenceWorker periodically saves the configuration to disk if dirty.*
- [[config-server/src/server/server.go.md|Server.removeListener]] (method: defines_method) — *removeListener removes a client from the broadcast list via atomic pointer swap.*
- [[config-server/src/server/server.go.md|clientMailbox.Close]] (method: defines_method) — *Close signals the mailbox to stop accepting or draining messages without closing send.*
- [[config-server/src/server/server.go.md|clientMailbox.ensureInit]] (method: defines_method)
- [[config-server/src/server/server_test.go.md|mockLogger.Error]] (method: calls)
- [[config-server/src/server/server_test.go.md|mockLogger.Info]] (method: calls)
- [[config-server/src/server/server_test.go.md|mockLogger.Warning]] (method: calls)
- [[config-server/src/server/server_test.go.md|server_test.go]] (same_package)
- [[config-server/src/store/persistence.go.md|PersistenceManager.LoadWithVersion]] (method: calls) — *Backward-compatible with legacy flat ConfigMap JSON files (returns version 0).*
- [[config-server/src/store/persistence.go.md|PersistenceManager.Load]] (method: calls) — *If the file does not exist, it returns an empty ConfigMap and no error.*
- [[config-server/src/store/persistence.go.md|PersistenceManager.SaveWithVersion]] (method: calls) — *SaveWithVersion writes the given ConfigMap (and optional version > 0) atomically to disk.*
- [[config-server/src/store/persistence.go.md|persistence.go]] (imports)
<<<<<<< HEAD
- [[config-server/src/store/store.go.md|Store.GetWithVersion]] (method: calls) — *GetWithVersion returns the current immutable COW configuration snapshot and*
- [[config-server/src/store/store.go.md|Store.Get]] (method: calls)
- [[config-server/src/store/store.go.md|Store.ReplaceWithVersion]] (method: calls) — *the resulting monotonic version. If explicitVersion is supplied and higher*
=======
- [[config-server/src/store/store.go.md|Store.GetWithVersion]] (method: calls) — *Callers MUST treat the returned map as immutable.*
- [[config-server/src/store/store.go.md|Store.Get]] (method: calls) — *Callers MUST treat the returned map as immutable.*
- [[config-server/src/store/store.go.md|Store.ReplaceWithVersion]] (method: calls) — *otherwise it increments by 1.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[config-server/src/store/store.go.md|Store]] (struct: calls) — *100% lock-free reads while maintaining atomic, side-effect-free updates.*

### 🔌 Consumers (Inbound)
- [[config-server/cmd/config-server/main.go.md|main.go]] (calls)
- [[config-server/src/grpc_control/grpc_service.go.md|grpc_service.go]] (calls)
- [[config-server/src/grpc_control/service_test.go.md|service_test.go]] (calls)
- [[config-server/src/server/connection.go.md|connection.go]] (calls)
- [[config-server/src/server/connection.go.md|connection.go]] (same_package)
- [[config-server/src/server/controller.go.md|controller.go]] (calls)
- [[config-server/src/server/controller.go.md|controller.go]] (same_package)
- [[config-server/src/server/server.go.md|NewServer]] (function: belongs_to) — *NewServer creates a new Config Server.*
<<<<<<< HEAD
- [[config-server/src/server/server.go.md|Server.BroadcastConfig]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.BroadcastFullRefresh]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.GetActiveClients]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.GetClientNames]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.ReloadConfig]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.SaveSync]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.SetOnUpdate]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.Start]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.Stop]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.TriggerSave]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.addListener]] (method: belongs_to)
=======
- [[config-server/src/server/server.go.md|Server.BroadcastConfig]] (method: belongs_to) — *BroadcastConfig sends a delta/merge configuration update to all connected clients.*
- [[config-server/src/server/server.go.md|Server.BroadcastFullRefresh]] (method: belongs_to) — *Used when keys are deleted or configuration is reloaded from disk so clients purge removed keys.*
- [[config-server/src/server/server.go.md|Server.GetActiveClients]] (method: belongs_to) — *GetActiveClients returns the current number of connected clients lock-free.*
- [[config-server/src/server/server.go.md|Server.GetClientNames]] (method: belongs_to) — *GetClientNames returns the names of all currently connected clients lock-free in sorted order.*
- [[config-server/src/server/server.go.md|Server.ReloadConfig]] (method: belongs_to) — *re-merging AppConfig baseline capabilities before broadcasting a FULL_REFRESH.*
- [[config-server/src/server/server.go.md|Server.SaveSync]] (method: belongs_to) — *SaveSync immediately commits the current store state and version to disk synchronously, clearing dirty status.*
- [[config-server/src/server/server.go.md|Server.SetOnUpdate]] (method: belongs_to) — *SetOnUpdate atomically registers the callback invoked when configuration state changes.*
- [[config-server/src/server/server.go.md|Server.Start]] (method: belongs_to) — *Start listens for incoming TCP connections.*
- [[config-server/src/server/server.go.md|Server.Stop]] (method: belongs_to) — *Stop signals the server to shutdown and closes active client transports.*
- [[config-server/src/server/server.go.md|Server.TriggerSave]] (method: belongs_to) — *TriggerSave marks the state as dirty to trigger background persistence.*
- [[config-server/src/server/server.go.md|Server.addListener]] (method: belongs_to) — *addListener adds a client mailbox to the broadcast list via atomic pointer swap.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[config-server/src/server/server.go.md|Server.broadcastConfigLocked]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.broadcastConfigWithVersion]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.broadcastFullRefreshLocked]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.broadcastFullRefreshWithVersion]] (method: belongs_to)
<<<<<<< HEAD
- [[config-server/src/server/server.go.md|Server.broadcastRegistry]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.broadcastUpdateLocked]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.broadcastUpdateWithVersion]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.broadcastUpdate]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.flushDirtyOnce]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.persistenceWorker]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.removeListener]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server]] (struct: belongs_to)
- [[config-server/src/server/server.go.md|Server]] (struct: defines_method)
- [[config-server/src/server/server.go.md|clientMailbox.Close]] (method: belongs_to)
=======
- [[config-server/src/server/server.go.md|Server.broadcastRegistry]] (method: belongs_to) — *broadcastRegistry builds and broadcasts the active client registry deterministically under s.broadcastMu.*
- [[config-server/src/server/server.go.md|Server.broadcastUpdateLocked]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.broadcastUpdateWithVersion]] (method: belongs_to) — *broadcastUpdateWithVersion serializes mailbox enqueueing across concurrent mutators.*
- [[config-server/src/server/server.go.md|Server.broadcastUpdate]] (method: belongs_to) — *broadcastUpdate sends configuration updates using the current store version.*
- [[config-server/src/server/server.go.md|Server.flushDirtyOnce]] (method: belongs_to)
- [[config-server/src/server/server.go.md|Server.persistenceWorker]] (method: belongs_to) — *persistenceWorker periodically saves the configuration to disk if dirty.*
- [[config-server/src/server/server.go.md|Server.removeListener]] (method: belongs_to) — *removeListener removes a client from the broadcast list via atomic pointer swap.*
- [[config-server/src/server/server.go.md|Server]] (struct: belongs_to) — *Server represents the Config Server.*
- [[config-server/src/server/server.go.md|Server]] (struct: defines_method) — *Server represents the Config Server.*
- [[config-server/src/server/server.go.md|clientMailbox.Close]] (method: belongs_to) — *Close signals the mailbox to stop accepting or draining messages without closing send.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[config-server/src/server/server.go.md|clientMailbox.ensureInit]] (method: belongs_to)
- [[config-server/src/server/server.go.md|clientMailbox]] (struct: belongs_to) — *clientMailbox represents a dedicated outgoing queue for a client.*
- [[config-server/src/server/server.go.md|clientMailbox]] (struct: defines_method) — *clientMailbox represents a dedicated outgoing queue for a client.*
- [[config-server/src/server/server.go.md|newClientMailbox]] (function: belongs_to)
- [[config-server/src/server/server_test.go.md|server_test.go]] (calls)
- [[config-server/src/server/server_test.go.md|server_test.go]] (same_package)
<!-- SYNC:END -->
