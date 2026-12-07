# Project memory

## Product intent & audience

- CMS-style app with a blog: admin editor (title, article text, sidebar settings: status, publish date, SEO fields, tags, images) plus public blog list and article pages.
- Admin user is non-technical (Langley, BC — local timezone matters for dates); cares about visible correctness after publishing.

## Brand personality & voice

- Not yet established beyond `.bolt/prompt` guidance for beautiful, production-worthy pages.

## Visual design & UX direction

- Built with Vite + React, Tailwind CSS, lucide-react icons (per `.bolt/prompt`; no extra UI packages unless requested).
- Admin blog editor has a 10-second auto-save loop; publishing via Save Draft / Publish buttons. UX expectation: edits should never be silently reverted by auto-save.

## Decisions, constraints & rationale

- Blog editor auto-save only watches title/article text; other fields (publish date, status, SEO, tags, images) can be overwritten by auto-save after publish — root cause of user-reported "date not updating." Fix: auto-save must capture all fields and pause during explicit Save/Publish; editor reloads saved state after publish.
- Publish dates stored as local (Langley) midnight, not UTC/London, to avoid dates drifting a day early.
- Publish keeps any user-set date (past or future); today is only the default when date is empty.
- Admin post list will show publish date (was showing creation date, which hid changes).

## Open questions & assumptions

- Assumed "block section" meant "blog section."
- Unresolved: should future-dated posts go live immediately (current behavior) or stay hidden until that date?
- Unresolved: is reordering posts by publish date (newest first) part of the desired behavior?