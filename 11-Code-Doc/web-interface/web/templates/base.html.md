---
microservice: 08-Squad-Agent
type: note
status: active
tags:
- '#service/08-Squad-Agent'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[web-interface/web/static/js/totp-stepup.js.md|totp-stepup.js]] (calls)
- [[web-interface/web/static/lib/router/PageRouter.js.md|PageRouter.js]] (calls)
- [[web-interface/web/templates/base.html.md|#OverlayNav (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#OverlaySide (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#Sidebar (nav)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#Sidenav (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#avatarSidebar (img)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#avatarTop (img)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#bastien-totp-modal (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#brain-switcher (select)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#brain-switcher-meta (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#cat-{{.ID}} (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#date_time (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#fleet-status-banner (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#fleet-status-details (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#fleet-status-dismiss (button)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#fleet-status-refresh (button)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#main (main)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l1-accordion (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l1-count (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l1-heading (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l1-items (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l2-accordion (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l2-count (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l2-items (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l3-accordion (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l3-count (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l3-items (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l4-accordion (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l4-count (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l4-items (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l5-accordion (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l5-count (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#mfe-l5-items (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#nav-access-control-link (a)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#nav-architect-badge (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#nav-mindmap-badge (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#nav-postgres-link (a)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#nav-secret-cipher-link (a)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#partOfProject (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#sidebar-architect-subnav (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#sidebar-brain-badge (strong)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#sidebar-brain-context (button)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#sidebar-close-mobile (button)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#sidebar-mindmap-subnav (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#sidebar-toggle (button)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#theme-toggle (button)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#topbar-mfa-countdown (span)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#topbar-mfa-lock-btn (button)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#topbar-mfa-pill (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#totp-modal-body (div)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#totp-modal-close (button)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|#totp-modal-title (h3)]] (element: belongs_to)
- [[web-interface/web/templates/base.html.md|CSRF_TOKEN]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|IS_ADMIN]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|IS_IAM_ADMIN]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|IS_LOGGED_IN]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|MFA_VERIFIED_UNTIL]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|SITE_BASE_URL]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|SITE_WSS_URL]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|TOTP_ENROLLED]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|USER_ROLE]] (constant: belongs_to)
- [[web-interface/web/templates/base.html.md|escapeHtml]] (function: belongs_to)
- [[web-interface/web/templates/base.html.md|pollFleetStatus]] (function: belongs_to) — *Synchronously apply theme from localStorage to prevent screen flashing*
- [[web-interface/web/templates/base.html.md|updateClock]] (function: belongs_to)
<!-- SYNC:END -->
