# Project memory

## Product intent & audience

- CMS-style app with a blog: admin editor (title, article text, sidebar settings: status, publish date, SEO fields, tags, images) plus public blog list and article pages.
- Admin user is non-technical (Langley, BC — local timezone matters for dates); cares about visible correctness after publishing.

## Brand personality & voice

- Not yet established beyond `.bolt/prompt` guidance for beautiful, production-worthy pages.

## Visual design & UX direction

- Built with Vite + React, Tailwind CSS, lucide-react icons (per `.bolt/prompt`; no extra UI packages unless requested).
- Admin blog editor has a 10-second auto-save loop; publishing via Save Draft / Publish buttons. UX expectation: edits should never be silently reverted by auto-save.
- Single "Publish date and time" field replaces dual date boxes; Publish button relabels to "Schedule" when date is future.
- Admin list shows status tags: "Scheduled for [date]", "Published", or "Draft"; lists publish date, not creation date.

## Decisions, constraints & rationale

- Auto-save must capture all fields and pause during explicit Save/Publish; editor reloads saved state after publish (root cause of user-reported "date not updating").
- Publish dates stored as local (Langley) midnight, not UTC, to avoid dates drifting a day early.
- Publish keeps any user-set date; today is only the default when date is empty.
- Future-dated posts stay hidden (blog list, article page, direct links) until their date/time; appear automatically on that date. Moving date back/forward toggles visibility. Enforcement in database.
- Blog list ordered by publish date, newest first; changing a date reorders the post.
- Related posts on article pages show only live posts.
- Resolved: overdue scheduled posts ("Bleeding Gums", "Invisalign or Braces") are reverted to drafts; user declined new dates for now — they stay hidden until manually dated and published/scheduled.
- Remaining two scheduled posts kept as-is: "Tooth Extraction Aftercare" (Dec 14, 2026) and "Can This Tooth Be Saved?" (Dec 30, 2026) — will auto-publish on those dates.

## Open questions & assumptions

- None currently open; drafts await user-chosen dates before going live.