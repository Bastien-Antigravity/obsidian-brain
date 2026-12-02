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
Automatically generated mirror for `config-server/src/store/persistence_test.go`.

> **Essential Process**:
> Unit tests for PersistenceManager, verifying atomic file saving, JSON formatting, directory creation, and recovery from non-existent or corrupted files.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[config-server/src/store/persistence.go.md|NewPersistenceManager]] (function: calls) — *NewPersistenceManager creates a new manager for the given file path.*
- [[config-server/src/store/persistence.go.md|PersistenceManager.LoadWithVersion]] (method: calls) — *Backward-compatible with legacy flat ConfigMap JSON files (returns version 0).*
- [[config-server/src/store/persistence.go.md|PersistenceManager.Load]] (method: calls) — *If the file does not exist, it returns an empty ConfigMap and no error.*
- [[config-server/src/store/persistence.go.md|PersistenceManager.SaveWithVersion]] (method: calls) — *SaveWithVersion writes the given ConfigMap (and optional version > 0) atomically to disk.*
- [[config-server/src/store/persistence.go.md|PersistenceManager.Save]] (method: calls) — *prevent file corruption in case of crashes during the write process.*
- [[config-server/src/store/persistence.go.md|persistence.go]] (same_package)
- [[config-server/src/store/persistence_test.go.md|mockLogger.Critical]] (method: defines_method)
- [[config-server/src/store/persistence_test.go.md|mockLogger.Error]] (method: defines_method)
- [[config-server/src/store/persistence_test.go.md|mockLogger.Info]] (method: defines_method)
- [[config-server/src/store/persistence_test.go.md|mockLogger.Warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[config-server/src/store/persistence_test.go.md|TestPersistenceLoadNonExistent]] (function: belongs_to)
- [[config-server/src/store/persistence_test.go.md|TestPersistenceSaveLoad]] (function: belongs_to)
- [[config-server/src/store/persistence_test.go.md|TestPersistenceVersionEnvelopeAndLegacyCompat]] (function: belongs_to)
- [[config-server/src/store/persistence_test.go.md|mockLogger.Critical]] (method: belongs_to)
- [[config-server/src/store/persistence_test.go.md|mockLogger.Error]] (method: belongs_to)
- [[config-server/src/store/persistence_test.go.md|mockLogger.Info]] (method: belongs_to)
- [[config-server/src/store/persistence_test.go.md|mockLogger.Warning]] (method: belongs_to)
- [[config-server/src/store/persistence_test.go.md|mockLogger]] (struct: belongs_to)
- [[config-server/src/store/persistence_test.go.md|mockLogger]] (struct: defines_method)
<!-- SYNC:END -->
