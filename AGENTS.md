---
microservice: obsidian-brain
type: rules
status: active
tags:
- '#service/obsidian-brain'
- '#domain/knowledge'
- '#type/rules'
- '#state/active'
- '#zone/0-core'
---

# AGENTS.md: obsidian-brain

## Repository Mission & 3-Part Architecture Boundaries
`obsidian-brain` is the centralized knowledge vault, architecture registry, operational runbook SSoT, and AI automation hub for the Bastien-Antigravity ecosystem. Three distinct parts work together with strict separation of responsibilities:

1. **`obsidian-brain` (Knowledge, Specs & Governance SSoT)**:
   - `00-AI-Orchestration`: Operational modes (`Config/MODE-MANUAL.md`), session state, and workflows
   - `01-Strategic-Nexus`: Strategic ADRs, anti-backlog, and long-horizon decisions
   - `02-Business-BDD`: Domain glossary, BDD behavior specifications (`FEAT-*.md`), acceptance criteria
   - `03-Tech-Stack`: Authoritative architecture standards (`02-Project-Architecture/`) and coding conventions
   - `04-Rapid-Prototyping`: Mode 2 Free-Labs isolated experimentation playground (quarantined from production)
   - `05-Fleet-Operation`: Fleet SSoT (`00-Repo-Control/{inventory,service-registry}.json`), templates, and centralized GitHub Actions (`master-ci.yml`, `master-docker-publish.yml`)
   - `06-Microservices`: Service specification hubs and capability maps
   - `07-Core-KMS`: Authoritative AI Role-Prompts SSoT (`Role-Prompts/`) and tag taxonomy
   - `10-Agent-Factory`: Archived legacy agent factory prototype (`archive/legacy-demo/`; live runtime lives in `08-Squad-Agent`)
   - `11-Code-Doc`: Machine-generated code documentation mirror (owned by `09-RAG-Engine` `CodeDocSynchronizer`)
   - `99-Humans`: Human-only onboarding guides (`#ai/ignore`)
2. **`08-Squad-Agent` (Governance Engine Room, Scaffolder & Live Squad Daemon)**:
   - Owns the 42-command CLI router (`main.py`), polyglot scaffolding (`scaffold-microservice`, `scaffold-new-brain`), persona compilation (`convert-agents`), topological Git orchestration (`fleet-commander`), all 6 mechanical compliance gates (`fleet-audit`), and the live NATS/REST/gRPC Squad & AutoRepair daemon.
3. **`09-RAG-Engine` (Semantic & AST Knowledge Plane)**:
   - Owns continuous filesystem/NATS indexing into PostgreSQL (`pgvector` + code symbol graph), FastMCP `obsidian_rag` retrieval tools for AI agents, `11-Code-Doc` synchronization (`sync-docs`), and `@obsidian [[...]]` drift alignment.

- **Configuration Link**: `standalone.yaml -> ../docker-deployment/modes/local/config/native.yaml`

## Key Commands & Verification
Every executable Python submodule owns its local `.venv` (`08-Squad-Agent/.venv`, `09-RAG-Engine/.venv`). Never run bare `pip`, `pytest`, or global `python3` against subproject entrypoints.
```bash
# Provision local .venv environments for Python subprojects
make setup

# Run full vault Python lint, compliance, and unit test verification
make verify

# Run unified 6-gate fleet compliance audit (from workspace root)
../fleet.sh audit --fleet

# Run ecosystem preflight check (uses 08-Squad-Agent/.venv)
08-Squad-Agent/.venv/bin/python 08-Squad-Agent/main.py preflight-check

# Scaffold a new microservice (Go, Python, Rust, or C++)
08-Squad-Agent/.venv/bin/python 08-Squad-Agent/main.py scaffold-microservice --name <name> --lang <go|python|rust|cpp>

# Re-index workspace or synchronize 11-Code-Doc mirrors (uses 09-RAG-Engine/.venv; query via obsidian_rag MCP)
09-RAG-Engine/.venv/bin/python 09-RAG-Engine/main.py index
09-RAG-Engine/.venv/bin/python 09-RAG-Engine/main.py sync-docs

# Verify individual Python microservices
make -C 08-Squad-Agent verify
make -C 09-RAG-Engine verify

# Check vault frontmatter & persona coherence
08-Squad-Agent/.venv/bin/python 08-Squad-Agent/main.py ensure-frontmatter --check
08-Squad-Agent/.venv/bin/python 08-Squad-Agent/main.py check-coherence
```

## AI Development & Integration Guidelines
1. **Authoritative Standards SSoT**: Follow `03-Tech-Stack/02-Project-Architecture/` for architecture blueprints and `07-Core-KMS/Role-Prompts/03-Developer/Squad/` (e.g., `Python-Integration-Specialist.md`) for language coding rules rather than duplicating rule sets across repo docs.
2. **Python Repository Rules (Mechanically Enforced)**:
   - Local `<repo>/.venv` per executable Python repo (`make setup` / `make verify`, `python -m pip`, zero global Python fallback).
   - Mandatory startup contract: boot microservices via `init_microservice("<service-name>", file_path=__file__)` + `bootstrap_microservice` and `LifecycleManager` from `microservice_toolbox` (never hardcode `load_config("standalone")`).
   - Bastien formatting & imports: `#!/usr/bin/env python`, `# coding:utf-8`, Triple-Block header (`ESSENTIAL PROCESS`, `DATA FLOW`, `KEY PARAMETERS`), **95-dash** dividers, single-line granular camelCase-aliased external/stdlib imports, unaliased internal imports, and `pathlib.Path` / `PureWindowsPath` (zero `.replace("\\", "/")` or `.parents` `sys.path` climbing).
3. **Markdown Frontmatter Standard**: Every markdown file in this vault MUST begin with canonical YAML frontmatter (`microservice`, `type`, `status`, `tags`).
4. **Encrypted Credentials**: Never commit plaintext secrets to markdown notes or config files. Use `ENC(...)` tokens.
5. **No Broken Links**: Always use relative links or verified obsidian wikilinks.
6. **Code-Doc Mirror Management (`11-Code-Doc/`)**: Files under `11-Code-Doc/` are machine-generated by `CodeDocSynchronizer`. AI agents and developers must NEVER create files in `11-Code-Doc/` manually. When editing notes in `11-Code-Doc/`, never alter or delete content enclosed within `<!-- SYNC:START -->` and `<!-- SYNC:END -->` markers. Manual commentary must strictly be placed outside these markers (e.g. under `## 🔍 Implementation Details`).
7. **Obsidian Alignment Tagging (`@obsidian [[...]]`)**: When implementing or refactoring core interfaces, controllers, and BDD specifications, add `@obsidian [[Doc-Title]]` comment tags in source code to bind implementations to architecture notes in PostgreSQL `alignment_links` for automatic drift detection.
8. **Ecosystem L1 Retry and OpenMFE Registration Standard**: Microservices exporting UIs (`09-RAG-Engine`, `08-Squad-Agent`) register with `web-interface` via `microservice_toolbox.spec.publish_with_lifecycle` (infinite background retry with exponential backoff and dynamic capability resolution). Inter-service connectors use `conn_manager` (`MaxRetries: -1`) with lock-free atomic `Endpoint` pointers.
