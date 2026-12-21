---
source: obsidian-brain/08-Squad-Agent/src/core/switch_mode.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:34.495462
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: switch_mode.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/core/switch_mode.py`.

> **Essential Process**:
> Switches the operational protocol of the AI Squad by atomically updating the MODE-MANUAL.md and all associated AI-Session-State.md files.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/core/switch_mode.py.md|MODES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/core/switch_mode.py.md|_atomic_write_text]] (function: belongs_to) — *Writes UTF-8 content to a sibling .tmp file, fsyncs, and atomically replaces target.*
- [[obsidian-brain/08-Squad-Agent/src/core/switch_mode.py.md|apply_mode_protocol]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/core/switch_mode.py.md|get_mode_choice_interactive]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/core/switch_mode.py.md|main]] (function: belongs_to) — *Entry point for standalone execution.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
