-- Timuverse searchable directory upgrade
-- Apply after 001_initial_schema.sql in the Supabase SQL Editor.
-- This migration adds searchable aliases/keywords and a public, RLS-respecting search function.

alter table public.listings
  add column if not exists search_keywords text not null default '';

drop index if exists public.listings_search_idx;
alter table public.listings drop column if exists search_document;

alter table public.listings
  add column search_document tsvector generated always as (
    setweight(to_tsvector('simple', coalesce(title, '')), 'A') ||
    setweight(to_tsvector('simple', coalesce(search_keywords, '')), 'A') ||
    setweight(to_tsvector('english', coalesce(description, '')), 'B') ||
    setweight(to_tsvector('simple', coalesce(city_or_area, '')), 'C') ||
    setweight(to_tsvector('simple', coalesce(lga, '')), 'C') ||
    setweight(to_tsvector('simple', coalesce(state, '')), 'D')
  ) stored;

create index listings_search_idx on public.listings using gin(search_document);

create or replace function public.search_public_listings(
  p_search_text text default null,
  p_state text default null,
  p_lga text default null,
  p_category_id bigint default null,
  p_listing_type public.listing_type default null,
  p_limit integer default 50
)
returns table (
  id uuid,
  listing_type public.listing_type,
  category_id bigint,
  title text,
  slug text,
  description text,
  public_phone text,
  public_whatsapp text,
  public_email text,
  website_url text,
  social_links jsonb,
  state text,
  lga text,
  city_or_area text,
  service_area text,
  address_public text,
  google_maps_url text,
  created_at timestamptz
)
language sql
stable
security invoker
set search_path = public
as $$
  select
    l.id, l.listing_type, l.category_id, l.title, l.slug, l.description,
    l.public_phone, l.public_whatsapp, l.public_email, l.website_url, l.social_links,
    l.state, l.lga, l.city_or_area, l.service_area, l.address_public,
    l.google_maps_url, l.created_at
  from public.listings as l
  where l.status = 'approved'
    and (nullif(trim(coalesce(p_search_text, '')), '') is null
      or l.search_document @@ websearch_to_tsquery('simple', trim(p_search_text)))
    and (nullif(trim(coalesce(p_state, '')), '') is null or lower(l.state) = lower(trim(p_state)))
    and (nullif(trim(coalesce(p_lga, '')), '') is null or lower(coalesce(l.lga, '')) = lower(trim(p_lga)))
    and (p_category_id is null or l.category_id = p_category_id)
    and (p_listing_type is null or l.listing_type = p_listing_type)
  order by
    lower(coalesce(l.state, '')),
    lower(coalesce(l.lga, '')),
    lower(coalesce(l.city_or_area, '')),
    lower(l.title),
    lower(l.slug)
  limit greatest(1, least(coalesce(p_limit, 50), 100));
$$;

grant execute on function public.search_public_listings(text, text, text, bigint, public.listing_type, integer)
  to anon, authenticated;

comment on column public.listings.search_keywords is
  'Owner/admin supplied search aliases and service terms; include common wording customers may use.';
comment on function public.search_public_listings(text, text, text, bigint, public.listing_type, integer) is
  'Returns approved public listings matching keywords and optional location/category filters, ordered by location then alphabetically.';
