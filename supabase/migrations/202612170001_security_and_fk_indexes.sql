-- Majan Cooling: least-privilege helper access and missing application FK indexes.
-- Review and test in staging before applying to production.
begin;

revoke all on function public.is_site_admin() from public;
revoke all on function public.is_site_admin() from anon;
grant execute on function public.is_site_admin() to authenticated;

create index if not exists gallery_photos_created_by_idx
  on public.gallery_photos (created_by);

create index if not exists site_content_updated_by_idx
  on public.site_content (updated_by);

commit;
