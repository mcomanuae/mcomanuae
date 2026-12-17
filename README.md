# Majan Cooling website

Static website for Majan Cooling, served from GitHub Pages/custom-domain hosting.

## Project files
- `index.html` — public website, service enquiry form, gallery and admin interface.
- `favicon.png` — site icon.
- `robots.txt` and `sitemap.xml` — crawler guidance and sitemap.
- `supabase/migrations/` — reviewed SQL changes that must be applied separately to the connected Supabase project.

## Local preview
Open `index.html` in a browser for the static UI. Cloud booking, gallery and admin features require the Supabase project configuration already used by the site.

## Safe change workflow
1. Make changes on a feature branch.
2. Review the diff and run the checks described in `SUPABASE_SETUP.md`.
3. Apply database migrations only after reviewing them in the Supabase SQL editor.
4. Merge to `main` and publish only with explicit owner approval.

Never commit Supabase service-role keys, passwords, access tokens or private customer data.
