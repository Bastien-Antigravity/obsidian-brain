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
Automatically generated mirror for `distributed-config/src/strategies/strategies_test.go`.

> **Essential Process**:
> Strategy integration test suite verifying standalone fallback generation, cloud read-only vs writeback rules, and test environment IP enforcement.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|Config.GetAddress]] (method: calls) — *It looks for "ip" and "port" keys in the capability configuration.*
- [[distributed-config/src/core/config.go.md|Config.GetVersion]] (method: calls) — *GetVersion returns the last applied configuration revision.*
- [[distributed-config/src/core/config.go.md|Config.Get]] (method: calls) — *Returns an empty string if not found.*
- [[distributed-config/src/core/config.go.md|Config.ValidateMandatoryServices]] (method: calls)
- [[distributed-config/src/core/config.go.md|config.go]] (imports)
- [[distributed-config/src/core/defaults.go.md|NewDefaultConfig]] (function: calls)
- [[distributed-config/src/network/backoff_test.go.md|backoff_test.go]] (imports)
- [[distributed-config/src/network/client.go.md|NewClient]] (function: calls) — *NewClient creates a new Config Client and connects to the server.*
- [[distributed-config/src/schemas/config.pb.go.md|config.pb.go]] (imports)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Close]] (method: calls)
<<<<<<< HEAD
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeysWithOCC]] (method: calls)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeys]] (method: calls)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Load]] (method: calls)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOCC]] (method: calls) — *Staging/Read-only behavior: Update locally only.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Set]] (method: calls) — *7. Start background hot-reload / self-healing listener after all cold-path checks pass*
=======
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeysWithOCC]] (method: calls) — *DeleteKeysWithOCC sends key deletion request to the server with OCC validation.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.DeleteKeys]] (method: calls) — *DeleteKeys sends key deletion request to the server and waits for ACK before deleting locally.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Load]] (method: calls)
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.SetWithOCC]] (method: calls) — *SetWithOCC pushes updates with an expected version to validate OCC.*
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Set]] (method: calls)
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[distributed-config/src/strategies/cloud.go.md|CloudStrategy.Sync]] (method: calls)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (same_package)
- [[distributed-config/src/strategies/cloud.go.md|syncCapabilitiesToLiveConfig]] (function: calls) — *into a map[string]map[string]string delta and merges them into cfg.LiveConfig via cfg.Set.*
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Critical]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Debug]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Error]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Info]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Logon]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Logout]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Report]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Schedule]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Stream]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Trade]] (method: defines_method)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (calls)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (same_package)
- [[distributed-config/src/strategies/standalone.go.md|standalone.go]] (calls)
- [[distributed-config/src/strategies/standalone.go.md|standalone.go]] (same_package)
- [[distributed-config/src/strategies/strategies_test.go.md|TestCloudStrategy_EnvironmentFirstBootWithCFAndLS]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestCloudStrategy_Production]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestCloudStrategy_SetAndDeleteWaitForServerAck]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestCloudStrategy_SkipsWildcardBindIPsOnLoadAndSync]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestCloudStrategy_Staging]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestCloudStrategy_SyncsCapabilitiesToLiveConfigAndServer]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestStandaloneStrategy]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestStandaloneStrategy_OCCAndVersionIncrement]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestSyncCapabilitiesToLiveConfig_SkipsWildcardBindIPs]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|TestTestStrategy]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|safesocketClientForTest]] (function: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Critical]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Debug]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Error]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Info]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Logon]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Logout]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Report]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Schedule]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Stream]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Trade]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger.Warning]] (method: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger]] (struct: belongs_to)
- [[distributed-config/src/strategies/strategies_test.go.md|strategyTestLogger]] (struct: defines_method)
<!-- SYNC:END -->
