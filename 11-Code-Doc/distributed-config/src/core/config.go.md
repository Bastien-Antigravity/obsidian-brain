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
Automatically generated mirror for `distributed-config/src/core/config.go`.

> **Essential Process**:
> Core configuration model defining the unified Config struct, immutable atomic capability snapshots, atomic RuntimeSnapshot (sections + server_epoch + version), and explicit distributed write outcome contracts. Boundary Failure Policy: Rejects stale snapshots, version gaps, and epoch mismatches explicitly via sentinel errors without mutating local runtime state.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/core/config.go.md|Config.ApplyCommittedDeletion]] (method: defines_method) — *has not already advanced runtime state to ackVersion or higher.*
- [[distributed-config/src/core/config.go.md|Config.ApplyCommittedMutation]] (method: defines_method) — *has not already advanced runtime state to ackVersion or higher (preventing stale overwrites).*
- [[distributed-config/src/core/config.go.md|Config.ApplyLocalDeleteWithOCC]] (method: defines_method) — *increments the local runtime revision under a single writeMu acquisition.*
- [[distributed-config/src/core/config.go.md|Config.ApplyLocalSetWithOCC]] (method: defines_method) — *the local runtime revision under a single writeMu acquisition (race-free standalone OCC).*
- [[distributed-config/src/core/config.go.md|Config.ApplyRemoteDelta]] (method: defines_method) — *or (0, false, ErrEpochMismatch) when a delta arrives from a new server epoch prior to full sync.*
- [[distributed-config/src/core/config.go.md|Config.Delete]] (method: defines_method) — *If keys slice is empty, removes the entire section.*
- [[distributed-config/src/core/config.go.md|Config.GetLogger]] (method: defines_method) — *GetLogger returns the active non-owning Logger lock-free without ever returning nil.*
- [[distributed-config/src/core/config.go.md|Config.GetRuntimeSnapshot]] (method: defines_method) — *GetRuntimeSnapshot returns a consistent detached snapshot of live sections, server epoch, and revision.*
- [[distributed-config/src/core/config.go.md|Config.GetServerEpoch]] (method: defines_method) — *GetServerEpoch returns the server incarnation identifier of the current runtime snapshot.*
- [[distributed-config/src/core/config.go.md|Config.GetVersion]] (method: defines_method) — *GetVersion returns the last applied configuration revision.*
- [[distributed-config/src/core/config.go.md|Config.Get]] (method: defines_method) — *Returns an empty string if not found.*
- [[distributed-config/src/core/config.go.md|Config.Lookup]] (method: defines_method) — *Checks live synchronized state first; for section "common", falls back to configured CommonConfig fields.*
- [[distributed-config/src/core/config.go.md|Config.MarshalJSON]] (method: defines_method) — *MarshalJSON serializes Common, an immutable Capabilities snapshot, and Local to JSON.*
- [[distributed-config/src/core/config.go.md|Config.PreviewSet]] (method: defines_method) — *structurally sharing untouched immutable sections. Supports "__DELETED__" sentinel values.*
- [[distributed-config/src/core/config.go.md|Config.ReplaceLive]] (method: defines_method) — *ReplaceLive atomically replaces the entire live configuration snapshot under writeMu.*
- [[distributed-config/src/core/config.go.md|Config.ReplaceRemoteSnapshot]] (method: defines_method) — *Across a server restart (different non-empty epoch), the new server snapshot is adopted unconditionally.*
- [[distributed-config/src/core/config.go.md|Config.ResetRuntimeRevision]] (method: defines_method) — *ResetRuntimeRevision clears tracked server epoch and revision without dropping current sections.*
- [[distributed-config/src/core/config.go.md|Config.SetLogger]] (method: defines_method) — *SetLogger atomically installs a non-owning canonical Logger for runtime and background goroutines.*
- [[distributed-config/src/core/config.go.md|Config.SetVersion]] (method: defines_method) — *SetVersion atomically updates the tracked configuration revision while preserving live sections and epoch.*
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: defines_method) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*
- [[distributed-config/src/core/config.go.md|Config.UnmarshalYAML]] (method: defines_method) — *preserving pre-existing default fields on Common when omitted in the YAML document.*
- [[distributed-config/src/core/config.go.md|Config.commonFieldLookup]] (method: defines_method) — *commonFieldLookup returns the static CommonConfig field and whether it is configured (non-empty).*
- [[distributed-config/src/core/config.go.md|Config.currentRuntimeLocked]] (method: defines_method)
- [[distributed-config/src/core/config.go.md|Config.currentSections]] (method: defines_method)
- [[distributed-config/src/core/config.go.md|Config.storeRuntimeLocked]] (method: defines_method)
- [[distributed-config/src/core/config.go.md|WriteOutcome.String]] (method: defines_method) — *String returns the canonical string representation of WriteOutcome.*

### 🔌 Consumers (Inbound)
- [[distributed-config/cmd/config-cli/main.go.md|main.go]] (calls)
- [[distributed-config/src/cgo_bridge/config.go.md|config.go]] (calls)
- [[distributed-config/src/cgo_bridge/networking.go.md|networking.go]] (calls)
- [[distributed-config/src/core/config.go.md|CommonConfig]] (struct: belongs_to) — *CommonConfig holds static node, tenant, resilience, security, and observability parameters shared across the ecosystem.*
- [[distributed-config/src/core/config.go.md|Config.ApplyCommittedDeletion]] (method: belongs_to) — *has not already advanced runtime state to ackVersion or higher.*
- [[distributed-config/src/core/config.go.md|Config.ApplyCommittedMutation]] (method: belongs_to) — *has not already advanced runtime state to ackVersion or higher (preventing stale overwrites).*
- [[distributed-config/src/core/config.go.md|Config.ApplyLocalDeleteWithOCC]] (method: belongs_to) — *increments the local runtime revision under a single writeMu acquisition.*
- [[distributed-config/src/core/config.go.md|Config.ApplyLocalSetWithOCC]] (method: belongs_to) — *the local runtime revision under a single writeMu acquisition (race-free standalone OCC).*
- [[distributed-config/src/core/config.go.md|Config.ApplyRemoteDelta]] (method: belongs_to) — *or (0, false, ErrEpochMismatch) when a delta arrives from a new server epoch prior to full sync.*
- [[distributed-config/src/core/config.go.md|Config.Delete]] (method: belongs_to) — *If keys slice is empty, removes the entire section.*
- [[distributed-config/src/core/config.go.md|Config.GetLogger]] (method: belongs_to) — *GetLogger returns the active non-owning Logger lock-free without ever returning nil.*
- [[distributed-config/src/core/config.go.md|Config.GetRuntimeSnapshot]] (method: belongs_to) — *GetRuntimeSnapshot returns a consistent detached snapshot of live sections, server epoch, and revision.*
- [[distributed-config/src/core/config.go.md|Config.GetServerEpoch]] (method: belongs_to) — *GetServerEpoch returns the server incarnation identifier of the current runtime snapshot.*
- [[distributed-config/src/core/config.go.md|Config.GetVersion]] (method: belongs_to) — *GetVersion returns the last applied configuration revision.*
- [[distributed-config/src/core/config.go.md|Config.Get]] (method: belongs_to) — *Returns an empty string if not found.*
- [[distributed-config/src/core/config.go.md|Config.Lookup]] (method: belongs_to) — *Checks live synchronized state first; for section "common", falls back to configured CommonConfig fields.*
- [[distributed-config/src/core/config.go.md|Config.MarshalJSON]] (method: belongs_to) — *MarshalJSON serializes Common, an immutable Capabilities snapshot, and Local to JSON.*
- [[distributed-config/src/core/config.go.md|Config.PreviewSet]] (method: belongs_to) — *structurally sharing untouched immutable sections. Supports "__DELETED__" sentinel values.*
- [[distributed-config/src/core/config.go.md|Config.ReplaceLive]] (method: belongs_to) — *ReplaceLive atomically replaces the entire live configuration snapshot under writeMu.*
- [[distributed-config/src/core/config.go.md|Config.ReplaceRemoteSnapshot]] (method: belongs_to) — *Across a server restart (different non-empty epoch), the new server snapshot is adopted unconditionally.*
- [[distributed-config/src/core/config.go.md|Config.ResetRuntimeRevision]] (method: belongs_to) — *ResetRuntimeRevision clears tracked server epoch and revision without dropping current sections.*
- [[distributed-config/src/core/config.go.md|Config.SetLogger]] (method: belongs_to) — *SetLogger atomically installs a non-owning canonical Logger for runtime and background goroutines.*
- [[distributed-config/src/core/config.go.md|Config.SetVersion]] (method: belongs_to) — *SetVersion atomically updates the tracked configuration revision while preserving live sections and epoch.*
- [[distributed-config/src/core/config.go.md|Config.Set]] (method: belongs_to) — *Performs a thread-safe atomic swap (Read-Copy-Update) serialized by writeMu.*
- [[distributed-config/src/core/config.go.md|Config.UnmarshalYAML]] (method: belongs_to) — *preserving pre-existing default fields on Common when omitted in the YAML document.*
- [[distributed-config/src/core/config.go.md|Config.commonFieldLookup]] (method: belongs_to) — *commonFieldLookup returns the static CommonConfig field and whether it is configured (non-empty).*
- [[distributed-config/src/core/config.go.md|Config.currentRuntimeLocked]] (method: belongs_to)
- [[distributed-config/src/core/config.go.md|Config.currentSections]] (method: belongs_to)
- [[distributed-config/src/core/config.go.md|Config.storeRuntimeLocked]] (method: belongs_to)
- [[distributed-config/src/core/config.go.md|Config]] (struct: belongs_to) — *Config is the thread-safe core configuration state container using immutable RCU snapshots.*
- [[distributed-config/src/core/config.go.md|Config]] (struct: defines_method) — *Config is the thread-safe core configuration state container using immutable RCU snapshots.*
- [[distributed-config/src/core/config.go.md|NewConfigWithCapabilities]] (function: belongs_to) — *NewConfigWithCapabilities constructs a default Config pre-populated with an immutable capabilities snapshot.*
- [[distributed-config/src/core/config.go.md|RuntimeSnapshot]] (struct: belongs_to) — *RuntimeSnapshot bundles live configuration sections with their exact server epoch and monotonic revision.*
- [[distributed-config/src/core/config.go.md|WriteCommitted]] (constant: belongs_to)
- [[distributed-config/src/core/config.go.md|WriteLocalOnly]] (constant: belongs_to)
- [[distributed-config/src/core/config.go.md|WriteOutcome.String]] (method: belongs_to) — *String returns the canonical string representation of WriteOutcome.*
- [[distributed-config/src/core/config.go.md|WriteOutcome]] (struct: belongs_to) — *WriteOutcome classifies the result of a configuration mutation request.*
- [[distributed-config/src/core/config.go.md|WriteOutcome]] (struct: defines_method) — *WriteOutcome classifies the result of a configuration mutation request.*
- [[distributed-config/src/core/config.go.md|WriteRejected]] (constant: belongs_to)
- [[distributed-config/src/core/config.go.md|cloneSections]] (function: belongs_to)
- [[distributed-config/src/core/config.go.md|configJSON]] (struct: belongs_to)
- [[distributed-config/src/core/config.go.md|configYAML]] (struct: belongs_to)
- [[distributed-config/src/core/config_test.go.md|config_test.go]] (calls)
- [[distributed-config/src/core/config_test.go.md|config_test.go]] (same_package)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (calls)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (imports)
- [[distributed-config/src/interfaces/config_strategy.go.md|config_strategy.go]] (imports)
- [[distributed-config/src/loader/env_loader.go.md|env_loader.go]] (imports)
- [[distributed-config/src/loader/loader.go.md|loader.go]] (imports)
- [[distributed-config/src/loader/loader_test.go.md|loader_test.go]] (imports)
- [[distributed-config/src/loader/path_resolver_test.go.md|path_resolver_test.go]] (imports)
- [[distributed-config/src/loader/validator.go.md|validator.go]] (imports)
- [[distributed-config/src/loader/validator_test.go.md|validator_test.go]] (imports)
- [[distributed-config/src/network/backoff.go.md|backoff.go]] (imports)
- [[distributed-config/src/network/client.go.md|client.go]] (calls)
- [[distributed-config/src/network/client.go.md|client.go]] (imports)
- [[distributed-config/src/network/network_resilience_test.go.md|network_resilience_test.go]] (imports)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (calls)
- [[distributed-config/src/network/network_test.go.md|network_test.go]] (imports)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (calls)
- [[distributed-config/src/network/proto_handler.go.md|proto_handler.go]] (imports)
- [[distributed-config/src/network/sync_logic_test.go.md|sync_logic_test.go]] (calls)
- [[distributed-config/src/network/sync_logic_test.go.md|sync_logic_test.go]] (imports)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (calls)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (imports)
- [[distributed-config/src/strategies/standalone.go.md|standalone.go]] (calls)
- [[distributed-config/src/strategies/standalone.go.md|standalone.go]] (imports)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (imports)
- [[distributed-config/src/strategies/test.go.md|test.go]] (imports)
<!-- SYNC:END -->
