# Supabase setup and security checklist

This website uses Supabase Auth, Postgres tables and a Storage bucket for the gallery.

## Existing application tables
The live project currently contains the website tables used by the app: `bookings`, `gallery_photos`, `site_admins` and `site_content`. The public website can read approved website copy and gallery records; visitors can submit new booking requests. Administrative reads and writes are intended to be restricted by Row Level Security (RLS) to users listed in `site_admins`.

## Before applying a migration
1. Confirm you are connected to the correct Supabase project.
2. Take a database backup or confirm point-in-time recovery is available.
3. Review the SQL migration in `supabase/migrations/`.
4. Run it in a staging project first where possible.
5. Verify an anonymous visitor can submit a booking but cannot read bookings, edit website copy or write/delete gallery records.
6. Verify the intended administrator can manage bookings, website copy and gallery uploads.
7. Verify a normal authenticated user who is not an administrator cannot perform those actions.

## Dashboard security
- Enable leaked-password protection in Supabase Auth password/security settings.
- Keep the service-role key server-side only; never place it in this static website.
- Review Auth redirect URLs and allowed origins for the production domain.
- Keep RLS enabled on all application tables.
- Review Storage policies for the gallery bucket separately from database policies.
- Restrict execution of the `public.is_site_admin()` helper to authenticated users; the migration contains this change.

## Operational checks
- Submit a test booking and confirm it appears only to the administrator.
- Upload a small test image, verify it appears in the public gallery, then delete it and verify the Storage object is removed.
- Check the browser console and Network panel for failed requests.
- Do not put real customer booking details into test fixtures or screenshots.

## Publishing
Database migrations are not automatically applied by a GitHub branch. Website changes are not published until the approved branch is merged and the hosting workflow deploys it.
