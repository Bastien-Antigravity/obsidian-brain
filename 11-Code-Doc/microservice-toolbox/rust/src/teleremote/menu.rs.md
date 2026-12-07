---
source: microservice-toolbox/rust/src/teleremote/menu.rs
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-12-06T13:18:44.145999
---

# Mirror: menu.rs

## 📝 Description
Automatically generated mirror for `microservice-toolbox/rust/src/teleremote/menu.rs`.

> **Essential Process**:
> ! Defines the interactive Telegram menu Action models, callback handler map builder, ! label collision disambiguation, and JSON menu serializer for Rust TeleClient. ! ! DATA FLOW: ! 1. Input: Action trees registered on TeleClient and optional OpenMFE priority. ! 2. Logic: Counts colliding leaf labels, registers full-path callbacks, and serializes rows. ! 3. Output: Telegram-compatible JSON menu strings and command callback maps. ! ! KEY PARAMETERS: ! - Action: Fluent menu element supporting nested sub_menu, input_prompt, and async callback. use serde::{Deserialize, Serialize}; use std::collections::HashMap; use std::future::Future; use std::pin::Pin; use std::sync::Arc;

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
