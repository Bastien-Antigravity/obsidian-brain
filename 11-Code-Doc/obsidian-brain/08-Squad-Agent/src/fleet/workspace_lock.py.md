---
source: obsidian-brain/08-Squad-Agent/src/fleet/workspace_lock.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-22T14:57:01.308474+00:00
---

# Mirror: workspace_lock.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/fleet/workspace_lock.py`.

> **Essential Process**:
> Provides a non-blocking exclusive OS workspace lock for FleetCommander mutating Git operations (push, sync, sync-deps, vault-sync) so concurrent CLI or AI sessions cannot interleave commits, lockfile rewrites, or pushes. Failure Policy: Fail-Fast with RuntimeError reporting the active lock holder's PID, action, and timestamp whenever the lock is already held.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
