---
microservice: distributed-config
type: note
status: active
tags:
- '#service/distributed-config'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `distributed-config/src/strategies/cloud.go`.

> **Essential Process**:
> Unified cloud configuration strategy implementation for Staging and Production, connecting over safe-socket to config-server for dynamic LiveConfig sync.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|Config.Delete]] (method: calls) — *If keys slice is empty, removes the entire section.*
- [[distributed-config/src/core/config.go.md|Config.GetCapability]] (method: calls) — *GetCapability extracts a specific capability dictionary and unmarshals it into the target struct.*
- [[distributed-config/src/core/config.go.md|Config.ValidateMandatoryServices]] (method: calls)
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/core/merger.go.md|DeepMerge]] (function: calls) — *Entries in source override entries in target.*
- [[distributed-config/src/loader/env_loader.go.md|LoadCommonFromEnv]] (function: calls)
- [[distributed-config/src/loader/loader.go.md|LoadConfigFromFileSafe]] (function: calls) — *config tags like CF_IP/CF_PORT are provided via ENV variables.*
- [[distributed-config/src/loader/loader.go.md|LoadConfigFromFile]] (function: calls) — *Fails fast if the file does not exist (never creates static fallback YAML files).*
- [[distributed-config/src/loader/validator.go.md|CheckProductionIPs]] (function: calls)
- [[distributed-config/src/loader/validator.go.md|CheckTestIPs]] (function: calls)
- [[distributed-config/src/loader/validator.go.md|validator.go]] (imports)
- [[distributed-config/src/network/backoff_test.go.md|backoff_test.go]] (imports)
- [[distributed-config/src/network/client.go.md|Client.GetConfig]] (method: calls)
- [[distributed-config/src/network/client.go.md|Client.UpdateConfigMapWithOCC]] (method: calls)
- [[distributed-config/src/network/client.go.md|Client.UpdateConfig]] (method: calls)
- [[distributed-config/src/network/client.go.md|Client.Watch]] (method: calls)
- [[distributed-config/src/network/client.go.md|NewClient]] (function: calls) — *NewClient creates a new Config Client and connects to the server.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Close]] (method: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeysWithOCC]] (method: defines_method) — *DeleteKeysWithOCC sends key deletion request to the server with OCC validation.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeys]] (method: defines_method) — *DeleteKeys sends key deletion request to the server and waits for ACK before deleting locally.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.GetHandler]] (method: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Load]] (method: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Name]] (method: defines_method)
<<<<<<< HEAD
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOCC]] (method: defines_method) — *Staging/Read-only behavior: Update locally only.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Set]] (method: defines_method) — *7. Start background hot-reload / self-healing listener after all cold-path checks pass*
=======
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOCC]] (method: defines_method) — *SetWithOCC pushes updates with an expected version to validate OCC.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Set]] (method: defines_method)
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Sync]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (same_package)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Error]] (method: calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Info]] (method: calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Warning]] (method: calls)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/factory/config_factory.go.md|config_factory.go]] (imports)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Close]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeysWithOCC]] (method: belongs_to) — *DeleteKeysWithOCC sends key deletion request to the server with OCC validation.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeys]] (method: belongs_to) — *DeleteKeys sends key deletion request to the server and waits for ACK before deleting locally.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.GetHandler]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Load]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Name]] (method: belongs_to)
<<<<<<< HEAD
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOCC]] (method: belongs_to) — *Staging/Read-only behavior: Update locally only.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Set]] (method: belongs_to) — *7. Start background hot-reload / self-healing listener after all cold-path checks pass*
=======
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOCC]] (method: belongs_to) — *SetWithOCC pushes updates with an expected version to validate OCC.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Set]] (method: belongs_to)
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Sync]] (method: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy]] (struct: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy]] (struct: defines_method)
- [[distributed-config/src/strategies/cloud.go.md|deepCopyInterfaceMap]] (function: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|hydrateCapabilitiesFromLiveConfig]] (function: belongs_to) — *from LiveConfig into cfg.Capabilities before the local YAML override pass.*
- [[distributed-config/src/strategies/cloud.go.md|isWildcardBindIP]] (function: belongs_to) — *overwrite peer-routable DNS addresses in config-server's shared LiveConfig store.*
- [[distributed-config/src/strategies/cloud.go.md|syncCapabilitiesToLiveConfig]] (function: belongs_to) — *into a map[string]map[string]string delta and merges them into cfg.LiveConfig via cfg.Set.*
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (same_package)
<!-- SYNC:END -->
