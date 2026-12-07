/*
# Blog posts become publicly visible only from their publish date

1. Modified Tables
- `blog_posts`: no column changes.

2. Security
- Replaces the public read policy "Public can read published blog posts".
  Visitors can now read a post only when its status is `published` AND its
  `published_at` date/time has been reached. Future-dated posts stay hidden
  (list, article page and direct links) and appear automatically once the date passes.
- Admin read/insert/update/delete policies are unchanged.

3. Notes
1. "Scheduled" is now simply a published post whose publish date is in the future.
2. Adds an index on (status, published_at) for the public blog list ordering.
*/

DROP POLICY IF EXISTS "Public can read published blog posts" ON public.blog_posts;
CREATE POLICY "Public can read published blog posts"
ON public.blog_posts FOR SELECT
TO anon, authenticated
USING (status = 'published' AND published_at IS NOT NULL AND published_at <= now());

CREATE INDEX IF NOT EXISTS blog_posts_status_published_at_idx
ON public.blog_posts (status, published_at DESC);