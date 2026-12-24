---
source: obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py
workspace: 08-Squad-Agent
type: code-mirror
status: auto-generated
last_sync: 2026-12-24T08:08:01.112740+00:00
---

# Mirror: github_sync.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py`.

> **Essential Process**:
> One-command idempotent GitHub repository metadata and Actions secret synchronization for FleetCommander (`github-sync`). Derives GitHub repository descriptions and topics directly from each repository's README.md frontmatter/summary and applies them via the native GitHub REST API using GITHUB_TOKEN/GH_TOKEN/GHCR_TOKEN (with optional `gh` CLI fallback). Enforces Fail-Fast + ERROR boundary handling with bounded 15s HTTP timeouts.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|fleet_commander.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|fleet_commander.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_GITHUB_API_BASE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_GITHUB_HTTP_TIMEOUT_SEC]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_OWNER_REPO_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_TLS_CONTEXT]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_github_api_request]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_lookup_squad_github_cfg]] (function: belongs_to) — *Returns the capabilities.squad_agent.github mapping from AppConfig when present.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_normalize_topic]] (function: belongs_to) — *Normalizes a tag/label into a valid GitHub repository topic slug (lowercase kebab-case).*
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_resolve_github_api_token]] (function: belongs_to) — *Resolves a GitHub API bearer token from OS environment or validated AppConfig, decrypting ENC(...).*
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_resolve_github_git_user]] (function: belongs_to) — *Resolves the GitHub username from OS environment or validated AppConfig, decrypting ENC(...).*
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|_resolve_owner_repo]] (function: belongs_to) — *Resolves '<owner>/<repo>' from inventory remote URL or git origin URL.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|add_topic]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|execute_github_sync_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/github_sync.py.md|extract_repo_github_metadata]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
