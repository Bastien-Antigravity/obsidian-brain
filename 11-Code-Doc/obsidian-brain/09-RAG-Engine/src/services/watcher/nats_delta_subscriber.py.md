---
source: obsidian-brain/09-RAG-Engine/src/services/watcher/nats_delta_subscriber.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-03T01:28:30.109939
---

# Mirror: nats_delta_subscriber.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/watcher/nats_delta_subscriber.py`.

> **Essential Process**:
> NATS push delta-indexing subscriber for the Obsidian Brain RAG Engine. Listens on `<prefix>.rag.delta` and `<prefix>.*.rag.delta` subjects for real-time file mutation events emitted by Git hooks, Squad-Agent AutoRepair, or CI runners, dispatching incremental `index_file` / `delete_file` operations without waiting for filesystem polling. External boundary failure policy: Graceful-Degrade + WARNING when NATS is unreachable; `UnifiedWatcher` remains active as local filesystem fallback.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
