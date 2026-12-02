---
microservice: flexible-logger
type: note
status: active
tags:
- '#service/flexible-logger'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Critical]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Debug]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Error]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.GetLevel]] (method: calls) — *GetLevel returns the current log level.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Info]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.Log]] (method: calls)
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetCallerSkip]] (method: calls) — *SetCallerSkip sets the number of stack frames to skip.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetLevel]] (method: calls) — *SetLevel sets the current log level.*
- [[flexible-logger/src/engine/log_engine.go.md|LogEngine.SetSamplingRate]] (method: calls) — *SetSamplingRate updates the non-critical log sampling rate atomically.*
- [[flexible-logger/src/engine/log_engine.go.md|isOnlyBufferFullErr]] (function: calls)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (same_package)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.Close]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.GetLastMsg]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.GetNotifyCount]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.IsClosed]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.Notify]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.Close]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.GetLastEntry]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.GetWriteCount]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.IsClosed]] (method: defines_method)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.Write]] (method: defines_method)
- [[flexible-logger/src/models/entry.go.md|LogEntry.Release]] (method: calls) — *Release decrements the reference count and returns the entry to the pool if 0.*
- [[flexible-logger/src/models/level.go.md|Level.String]] (method: calls)
- [[flexible-logger/src/models/notif_message.go.md|notif_message.go]] (imports)
- [[flexible-logger/src/sink/rolling_file.go.md|rolling_file.go]] (imports)

### 🔌 Consumers (Inbound)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (calls)
- [[flexible-logger/src/engine/log_engine.go.md|log_engine.go]] (same_package)
- [[flexible-logger/src/engine/log_engine_test.go.md|BenchmarkLogEngine_NoSampling]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.Close]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.GetLastMsg]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.GetNotifyCount]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.IsClosed]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier.Notify]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier]] (struct: belongs_to) — *MockNotifier for testing*
- [[flexible-logger/src/engine/log_engine_test.go.md|MockNotifier]] (struct: defines_method) — *MockNotifier for testing*
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.Close]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.GetLastEntry]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.GetWriteCount]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.IsClosed]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink.Write]] (method: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink]] (struct: belongs_to) — *MockSink for testing*
- [[flexible-logger/src/engine/log_engine_test.go.md|MockSink]] (struct: defines_method) — *MockSink for testing*
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_AllSeverityHelpersAndGetLevel]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_BackpressureAndUnboundQueue_SuppressStderr]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_Close]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_ConcurrentStress]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_DirectLogVsHelper_IdenticalCallerAttribution]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_ErrorCollectsCallerEvenWhenDisabled]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_Levels]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_MetadataFallback]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_NotifierError_DoesNotBlockSink]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_Sampling]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_SetCallerSkip_WrapperAttribution]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|TestLogEngine_SetSamplingRate_DynamicUpdate]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|emitLogAndHelperFromSameFunction]] (function: belongs_to)
- [[flexible-logger/src/engine/log_engine_test.go.md|sampleWrapperFacade]] (function: belongs_to) — *sampleWrapperFacade simulates a facade library (like universal-logger) that wraps LogEngine.*
- [[flexible-logger/src/factory/factory_test.go.md|factory_test.go]] (imports)
- [[flexible-logger/src/factory/logger_factory.go.md|logger_factory.go]] (imports)
- [[flexible-logger/src/profiles/audit.go.md|audit.go]] (imports)
- [[flexible-logger/src/profiles/cloud_native.go.md|cloud_native.go]] (imports)
- [[flexible-logger/src/profiles/common.go.md|common.go]] (imports)
- [[flexible-logger/src/profiles/devel.go.md|devel.go]] (imports)
- [[flexible-logger/src/profiles/high_perf.go.md|high_perf.go]] (imports)
- [[flexible-logger/src/profiles/minimal.go.md|minimal.go]] (imports)
- [[flexible-logger/src/profiles/no_lock.go.md|no_lock.go]] (imports)
- [[flexible-logger/src/profiles/profiles_test.go.md|profiles_test.go]] (imports)
- [[flexible-logger/src/profiles/standard.go.md|standard.go]] (imports)
<!-- SYNC:END -->
