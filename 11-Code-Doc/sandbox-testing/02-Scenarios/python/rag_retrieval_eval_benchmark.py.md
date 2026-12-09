---
source: sandbox-testing/02-Scenarios/python/rag_retrieval_eval_benchmark.py
workspace: sandbox-testing
type: code-mirror
status: auto-generated
last_sync: 2026-12-09T17:20:36.681980
---

# Mirror: rag_retrieval_eval_benchmark.py

## 📝 Description
Automatically generated mirror for `sandbox-testing/02-Scenarios/python/rag_retrieval_eval_benchmark.py`.

> **Essential Process**:
> Zone-2 live-fleet RAG retrieval quality and latency ablation benchmark scenario. Evaluates Recall@5, Recall@10, MRR, nDCG@10, Negative Rejection Rate, and p50/p95 query latency across five retrieval configurations (vector_only, lexical_only, hybrid_rrf, hybrid_rerank_boost, hybrid_contextual_graph) against live PostgreSQL + pgvector + BGE-M3. Boundary failure policy: Cleanly skips with exit code 0 when PostgreSQL or BGE-M3 is offline.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
