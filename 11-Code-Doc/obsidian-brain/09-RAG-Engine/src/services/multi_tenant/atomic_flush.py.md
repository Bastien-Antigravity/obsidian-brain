---
source: obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-09T17:20:31.775134
---

# Mirror: atomic_flush.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/services/multi_tenant/atomic_flush.py`.

> **Essential Process**:
> Single-transaction per-schema PostgreSQL batch flusher for StandardIndexingPipeline. Executes stale-row deletion and bulk upserts across embeddings, lexical_entries, parents, kms_nodes, kms_edges, and file_hashes within one ACID PostgreSQL transaction per schema. Boundary failure policy: Rollback + ERROR (re-raises on failure; zero partial commits).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
