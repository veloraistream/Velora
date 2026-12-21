VELORA STREAM — COMPLETE SUPABASE PACKAGE

Files included:
- index.html — your supplied website with the Supabase project connected. Existing design and page sections are preserved. Upload now checks that an admin account is signed in before sending media.
- VELORA-SUPABASE-SETUP.sql — safe setup for the streams table fields, public playback buckets, and authenticated upload policies. It does not change an existing streams primary-key type or existing statistics tables/views.

INSTALL
1. Open Supabase Dashboard for project qgvlixsrsgzdkomptfms.
2. Open SQL Editor and run the entire VELORA-SUPABASE-SETUP.sql file.
3. In Supabase Authentication, create/sign in with the admin account you will use for uploading.
4. Replace the old website index.html with the index.html from this ZIP, then publish/deploy again.
5. Sign in on the website, then upload a poster/video and publish.

IMPORTANT
- Public visitors can read/play uploaded media; only signed-in users can upload/edit/delete.
- Video bucket is configured for up to 2 GB per file, but your Supabase plan may impose lower limits. Very large videos may require resumable uploads or external video hosting.
- Existing stream_stats, stream_views and stream_ratings objects are intentionally not modified to avoid breaking your current database. Statistics may show a warning if those optional objects are not configured.
- Never use a service_role/secret key in browser code. This site uses the public anon key only.
