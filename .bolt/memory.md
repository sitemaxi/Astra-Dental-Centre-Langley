# Project memory

## Product intent & audience

- Site for Astra Dental Centre (Langley, BC), live at https://astradentalcentre.com (non-www canonical; www redirects to it).
- CMS-style app with a blog: admin editor (title, article text, sidebar settings: status, publish date, SEO fields, tags, images) plus public blog list and article pages.
- Admin user is non-technical; does her own SEO work in Google Search Console and cares about visible correctness after publishing.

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
- Future-dated posts stay hidden (blog list, article page, direct links) until their date/time; enforcement in database.
- Blog list ordered by publish date, newest first; related posts show only live posts.
- Resolved: overdue scheduled posts ("Bleeding Gums", "Invisalign or Braces") reverted to drafts; user will manually date/publish them later.
- Remaining scheduled posts: "Tooth Extraction Aftercare" (Dec 14, 2026) and "Can This Tooth Be Saved?" (Dec 30, 2026) — auto-publish on those dates.
- Canonical fix (approved plan): all site URLs non-www `https://astradentalcentre.com`. Site URL hard-coded in `SEOHead.tsx`, `SchemaMarkup.tsx`, `index.html` (og/twitter image fallbacks), `robots.txt`, `sitemap.xml`. Do not touch GTM/Analytics/Clarity tag URLs containing "www".
- Terms page visible "www.astradentalcentre.com" text: leave as is (user decision).
- Sitemap: swap 5 redirecting old service URLs to new paths (crowns/bridges → prosthodontics, white-fillings → composite-fillings, root-amputation → endodontics, gum-surgery → periodontics); remove other 3 (targets already listed — avoids duplicates). Sitemap goes 68 → 65 URLs. User resubmits sitemap in GSC after her own publish.
- Approved: blog post canonicals get trailing slash (`/blog/post-name/`), matched across article schema, blog breadcrumb, and internal links (list, featured, related). No route changes; slash-less URLs still work.
- Approved: 404 page loses homepage canonical and gets noindex; still returns real 404 status.
- Pending unpublished changes (security, blog dates, canonical/sitemap/slash fixes) go live together on next user publish.
- Known follow-up option: sitemap lists only blog index, not individual posts — offered, no decision yet.

## Open questions & assumptions

- Whether to add individual blog post URLs to the sitemap in a later pass — awaiting user.
- Flagged but untouched: none remaining (trailing slash and 404 canonical now approved to fix).
- Assumption: same www canonical issue exists on every page (single hard-coded site URL).
- Assumption: assistant cannot publish; all deploys done by the user.