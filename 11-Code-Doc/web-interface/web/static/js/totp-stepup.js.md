---
source: web-interface/web/static/js/totp-stepup.js
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T12:53:52.772165+00:00
---

# Mirror: totp-stepup.js

## 📝 Description
Automatically generated mirror for `web-interface/web/static/js/totp-stepup.js`.

> **Essential Process**:
> Global RFC 6238 TOTP Step-Up MFA ("Sudo Mode") modal controller, guided offline SVG QR enrollment wizard, recovery code exporter, and topbar 15-minute elevation countdown + instant Lock Now manager.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.bindEvents]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.closeModal]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.ensureElevated]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.fetchWithStepUp]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.handleLockNow]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.init]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.openModal]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.renderEnrollView]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.renderRecoveryCodesView]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.renderVerifyView]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.setVerifiedUntil]] (method: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.updateCountdownUI]] (method: defines_method)
- [[web-interface/web/static/lib/router/PageRouter.js.md|PageRouter.init]] (method: calls)
- [[web-interface/web/templates/base.html.md|CSRF_TOKEN]] (constant: calls)
- [[web-interface/web/templates/base.html.md|MFA_VERIFIED_UNTIL]] (constant: calls)
- [[web-interface/web/templates/base.html.md|TOTP_ENROLLED]] (constant: calls)
- [[web-interface/web/templates/base.html.md|escapeHtml]] (function: calls)

### 🔌 Consumers (Inbound)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.bindEvents]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.closeModal]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.ensureElevated]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.fetchWithStepUp]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.handleLockNow]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.init]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.openModal]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.renderEnrollView]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.renderRecoveryCodesView]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.renderVerifyView]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.setVerifiedUntil]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController.updateCountdownUI]] (method: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController]] (class: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|TOTPStepUpController]] (class: defines_method)
- [[web-interface/web/static/js/totp-stepup.js.md|escapeHtml]] (function: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|getCsrfToken]] (function: belongs_to)
- [[web-interface/web/static/js/totp-stepup.js.md|mountSafeSvg]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
