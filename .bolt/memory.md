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
- SEO canonical fix (planned): all site URLs must be non-www `https://astradentalcentre.com`. Site URL is hard-coded in `src/components/SEOHead.tsx`, `src/components/SchemaMarkup.tsx`, `index.html` (og/twitter image fallbacks), `public/robots.txt`, `public/sitemap.xml` (68 URLs). Each page's canonical should be its own non-www URL. Do not touch Google/Microsoft tag URLs (GTM, Analytics, Clarity) that contain "www".
- User filled in GSC inputs herself; she handles sitemap resubmission in Search Console after publish (publishing is done by the user, not the assistant).
- Pending unpublished changes (security, blog dates, canonical fix) go live together on next publish.

## Open questions & assumptions

- Terms page shows "www.astradentalcentre.com" as visible text — change or leave? Awaiting user answer.
- Sitemap still lists 8 old service URLs that now redirect (e.g. /general-dentistry/crowns/ → /prosthodontics/crowns/) — swap to new URLs? Awaiting answer.
- Flagged but untouched: blog post canonicals lack trailing slash; 404 page canonicals point to homepage.
- Assumption: same www canonical issue exists on every page (single hard-coded site URL).