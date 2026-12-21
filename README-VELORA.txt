VELORA STREAM — PUBLIC UPLOAD PACKAGE

Files included:
- index.html — your existing website; original design/layout retained. Upload no longer asks for login or an admin account.
- VELORA-SUPABASE-SETUP.sql — safe setup for streams fields and public media buckets, including anonymous uploads.

INSTALL
1. Open Supabase Dashboard for project qgvlixsrsgzdkomptfms.
2. Open SQL Editor and run the entire VELORA-SUPABASE-SETUP.sql file.
3. Replace the old website index.html with this package's index.html.
4. Deploy/publish the website again.
5. Open Upload Stream and publish a movie or series. No login/admin account is required.

IMPORTANT SECURITY NOTE
Public upload is enabled by request: anyone who can access the website/backend can upload files to the posters/videos buckets and add stream records. This can be abused for spam, storage usage, or unwanted content. Public visitors can read/play media. Updating/deleting stream records and storage objects remains limited to authenticated users by the included policies; no admin login screen is provided by this package.

The setup intentionally does not alter streams.id, existing statistics tables, or existing views. Existing stream_stats, stream_views and stream_ratings objects are left untouched. Some optional rating/view features may depend on your existing database schema.
Never put a Supabase service_role/secret key in browser code; use only the public anon key.
