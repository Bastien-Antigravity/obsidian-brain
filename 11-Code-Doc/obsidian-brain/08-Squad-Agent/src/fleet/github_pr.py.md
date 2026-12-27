---
source: obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py
workspace: 08-Squad-Agent
type: code-mirror
status: auto-generated
last_sync: 2026-12-27T11:28:47.401621+00:00
---

# Mirror: github_pr.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py`.

> **Essential Process**:
> Standard FleetCommander GitHub Release PR and Remote Hygiene engine (`./fleet.sh pr`). Verifies green Fleet CI on the head branch, optionally prunes superseded Dependabot PRs/branches and temporary restore* tags (preserving semver v* release tags), and idempotently opens or updates a release Pull Request from develop -> main. Boundary Failure Policy: Fail-Fast + ERROR with bounded 20s GitHub REST API timeouts.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_PR_HTTP_TIMEOUT_SEC]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_RESTORE_TAG_PREFIXES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_build_protection_restore_payload]] (function: belongs_to) — *Builds a GitHub REST PUT /branches/{branch}/protection payload from a GET snapshot.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_github_json_request]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_is_restore_tag]] (function: belongs_to) — *Returns True strictly for temporary restore* checkpoint tags (never semver v* tags).*
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_prune_dependabot_for_repo]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_prune_draft_releases_for_repo]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_prune_obsolete_workflow_runs_for_repo]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_prune_restore_tags_for_repo]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_prune_stale_actions_caches_for_repo]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|_reinit_base_branch_for_repo]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_pr.py.md|execute_github_pr_impl]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
