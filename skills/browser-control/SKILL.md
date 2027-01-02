---
name: browser-control
description: Browser control discipline for web apps where live state matters: verify the exact account first, prefer already-signed-in sessions, move slowly against risk controls, never handle the user's numeric codes or authenticator prompts, and verify results on the real page before reporting.
---

# Browser Control

Use the browser to control and verify web apps directly when live
state matters; do not claim a page state from stale copies.

## Rules

- Verify the exact account identity shown on the page before acting.
- Prefer an already-signed-in session; select the account instead of
  re-entering credentials where the site offers that route.
- Login priority: email sign-in, then passkey, then password.
- Numeric codes, choice popups and authenticator prompts belong to
  the user personally; the agent never inputs, chooses, or switches
  them.
- Move slowly and deliberately to avoid triggering risk controls;
  stop and report on rate-limit or account warnings.
- A connected integration is not proof it is usable in the current
  conversation; check in-conversation enablement before relying on it.
- After any change, read the result back on the real page and report
  verified versus unverified separately.
