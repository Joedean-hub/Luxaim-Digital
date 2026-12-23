-- Timuverse initial database foundation
-- Apply in a new Supabase project's SQL Editor. Review before using on an existing project.
create extension if not exists pgcrypto;
create type public.listing_type as enum ('business','professional','service','product','job','property','opportunity','event');
create type public.listing_status as enum ('draft','pending_review','approved','rejected','suspended');
create type public.verification_type as enum ('contact_confirmed','owner_confirmed','location_confirmed','google_listed','credentials_checked');

create table public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 display_name text, avatar_url text, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table public.locations (
 id bigint generated always as identity primary key, state text not null, lga text, city_or_area text,
 is_pilot boolean not null default false, created_at timestamptz not null default now(),
 unique nulls not distinct (state,lga,city_or_area)
);
create table public.categories (
 id bigint generated always as identity primary key, name text not null unique, slug text not null unique,
 description text, icon text, parent_id bigint references public.categories(id) on delete set null,
 listing_types public.listing_type[] not null default '{}', sort_order integer not null default 0, active boolean not null default true
);
create table public.listings (
 id uuid primary key default gen_random_uuid(), owner_id uuid references auth.users(id) on delete set null,
 listing_type public.listing_type not null, category_id bigint references public.categories(id) on delete set null,
 title text not null, slug text not null unique, description text not null,
 price_amount numeric(14,2), price_currency text not null default 'NGN', price_note text,
 contact_name text, public_phone text, public_whatsapp text, public_email text, website_url text,
 social_links jsonb not null default '{}'::jsonb, state text not null default 'Kaduna', lga text,
 city_or_area text, service_area text, address_public text, location_is_private boolean not null default true,
 google_maps_url text, status public.listing_status not null default 'pending_review',
 source text not null default 'owner_submission' check (source in ('owner_submission','admin_added','google_reference')),
 consent_to_publish boolean not null default false, approved_at timestamptz, expires_at timestamptz,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
 search_document tsvector generated always as (
  setweight(to_tsvector('english',coalesce(title,'')),'A') ||
  setweight(to_tsvector('english',coalesce(description,'')),'B') ||
  setweight(to_tsvector('english',coalesce(city_or_area,'')),'C') ||
  setweight(to_tsvector('english',coalesce(lga,'')),'C') ||
  setweight(to_tsvector('english',coalesce(state,'')),'D')
 ) stored,
 constraint listing_consent_required check (status='draft' or consent_to_publish=true),
 constraint listing_price_nonnegative check (price_amount is null or price_amount>=0)
);
create table public.listing_media (
 id uuid primary key default gen_random_uuid(), listing_id uuid not null references public.listings(id) on delete cascade,
 storage_path text not null, alt_text text, sort_order integer not null default 0, created_at timestamptz not null default now(),
 unique(listing_id,storage_path)
);
create table public.listing_verifications (
 id uuid primary key default gen_random_uuid(), listing_id uuid not null references public.listings(id) on delete cascade,
 verification public.verification_type not null, verified_by uuid references auth.users(id) on delete set null,
 note text, verified_at timestamptz not null default now(), unique(listing_id,verification)
);
create table public.favorites (
 user_id uuid not null references auth.users(id) on delete cascade,
 listing_id uuid not null references public.listings(id) on delete cascade, created_at timestamptz not null default now(),
 primary key(user_id,listing_id)
);
create table public.reviews (
 id uuid primary key default gen_random_uuid(), listing_id uuid not null references public.listings(id) on delete cascade,
 reviewer_id uuid not null references auth.users(id) on delete cascade, rating smallint not null check(rating between 1 and 5),
 body text, status text not null default 'pending_review' check(status in ('pending_review','published','hidden')),
 created_at timestamptz not null default now(), unique(listing_id,reviewer_id)
);
create table public.enquiries (
 id uuid primary key default gen_random_uuid(), listing_id uuid references public.listings(id) on delete set null,
 requester_id uuid references auth.users(id) on delete set null, name text not null, contact text not null,
 message text not null, status text not null default 'new' check(status in ('new','in_progress','resolved','closed')),
 created_at timestamptz not null default now()
);
create table public.listing_reports (
 id uuid primary key default gen_random_uuid(), listing_id uuid not null references public.listings(id) on delete cascade,
 reporter_id uuid references auth.users(id) on delete set null, reason text not null, details text,
 status text not null default 'open' check(status in ('open','reviewing','actioned','dismissed')), created_at timestamptz not null default now()
);

create index listings_search_idx on public.listings using gin(search_document);
create index listings_browse_idx on public.listings(status,listing_type,category_id,state,lga,city_or_area);
create index listings_owner_idx on public.listings(owner_id,created_at desc);
create index reviews_public_idx on public.reviews(listing_id,status,created_at desc);

create or replace function public.is_timuverse_admin()
returns boolean language sql stable security definer set search_path=''
as $$ select coalesce((auth.jwt()->'app_metadata'->>'role')='admin',false); $$;
create or replace function public.set_updated_at()
returns trigger language plpgsql set search_path=''
as $$ begin new.updated_at=now(); return new; end; $$;
create or replace function public.protect_listing_moderation_fields()
returns trigger language plpgsql security definer set search_path=''
as $$
begin
 if not public.is_timuverse_admin() and (
  new.status is distinct from old.status or new.approved_at is distinct from old.approved_at or new.source is distinct from old.source
 ) then raise exception 'Only Timuverse moderators can change listing approval fields'; end if;
 return new;
end; $$;
create trigger listings_updated_at before update on public.listings for each row execute function public.set_updated_at();
create trigger listings_moderation_guard before update on public.listings for each row execute function public.protect_listing_moderation_fields();

alter table public.profiles enable row level security;
alter table public.locations enable row level security;
alter table public.categories enable row level security;
alter table public.listings enable row level security;
alter table public.listing_media enable row level security;
alter table public.listing_verifications enable row level security;
alter table public.favorites enable row level security;
alter table public.reviews enable row level security;
alter table public.enquiries enable row level security;
alter table public.listing_reports enable row level security;

create policy "Profiles readable by owner" on public.profiles for select to authenticated using(id=auth.uid() or public.is_timuverse_admin());
create policy "Users create own profile" on public.profiles for insert to authenticated with check(id=auth.uid());
create policy "Users update own profile" on public.profiles for update to authenticated using(id=auth.uid()) with check(id=auth.uid());
create policy "Active categories are public" on public.categories for select to anon,authenticated using(active or public.is_timuverse_admin());
create policy "Locations are public" on public.locations for select to anon,authenticated using(true);
create policy "Approved listings are public; owners and admins see their own" on public.listings for select to anon,authenticated
 using(status='approved' or owner_id=auth.uid() or public.is_timuverse_admin());
create policy "Authenticated users submit listings" on public.listings for insert to authenticated
 with check(owner_id=auth.uid() and status in ('draft','pending_review') and consent_to_publish=true);
create policy "Owners edit own listings; admins manage all" on public.listings for update to authenticated
 using(owner_id=auth.uid() or public.is_timuverse_admin()) with check(owner_id=auth.uid() or public.is_timuverse_admin());
create policy "Admins delete listings" on public.listings for delete to authenticated using(public.is_timuverse_admin());
create policy "Media follows listing visibility" on public.listing_media for select to anon,authenticated using(
 exists(select 1 from public.listings l where l.id=listing_id and (l.status='approved' or l.owner_id=auth.uid() or public.is_timuverse_admin()))
);
create policy "Owners add media to own listings" on public.listing_media for insert to authenticated with check(
 exists(select 1 from public.listings l where l.id=listing_id and l.owner_id=auth.uid())
);
create policy "Owners remove own media" on public.listing_media for delete to authenticated using(
 exists(select 1 from public.listings l where l.id=listing_id and l.owner_id=auth.uid())
);
create policy "Verification labels visible on approved listings" on public.listing_verifications for select to anon,authenticated using(
 exists(select 1 from public.listings l where l.id=listing_id and l.status='approved') or public.is_timuverse_admin()
);
create policy "Admins manage verification labels" on public.listing_verifications for all to authenticated using(public.is_timuverse_admin()) with check(public.is_timuverse_admin());
create policy "Users manage their own favourites" on public.favorites for all to authenticated using(user_id=auth.uid()) with check(user_id=auth.uid());
create policy "Published reviews are public" on public.reviews for select to anon,authenticated using(status='published' or reviewer_id=auth.uid() or public.is_timuverse_admin());
create policy "Authenticated users submit reviews" on public.reviews for insert to authenticated with check(reviewer_id=auth.uid() and status='pending_review');
create policy "Reviewers edit own pending reviews" on public.reviews for update to authenticated using(reviewer_id=auth.uid() and status='pending_review') with check(reviewer_id=auth.uid() and status='pending_review');
create policy "Admins moderate reviews" on public.reviews for all to authenticated using(public.is_timuverse_admin()) with check(public.is_timuverse_admin());
create policy "Users create enquiries" on public.enquiries for insert to anon,authenticated with check(true);
create policy "Requesters and admins read enquiries" on public.enquiries for select to authenticated using(requester_id=auth.uid() or public.is_timuverse_admin());
create policy "Admins manage enquiries" on public.enquiries for update to authenticated using(public.is_timuverse_admin()) with check(public.is_timuverse_admin());
create policy "Anyone can report a listing" on public.listing_reports for insert to anon,authenticated with check(true);
create policy "Admins manage reports" on public.listing_reports for select to authenticated using(public.is_timuverse_admin());
create policy "Admins update reports" on public.listing_reports for update to authenticated using(public.is_timuverse_admin()) with check(public.is_timuverse_admin());

insert into public.categories(name,slug,description,icon,listing_types,sort_order) values
('Businesses','businesses','Shops, companies, restaurants and local businesses','store',array['business']::public.listing_type[],1),
('Services','services','Local services, trades and specialist help','wrench',array['service']::public.listing_type[],2),
('Professionals','professionals','Independent experts, freelancers and skilled people','user-round-check',array['professional']::public.listing_type[],3),
('Products & Shopping','products-shopping','Products offered by local sellers','shopping-bag',array['product']::public.listing_type[],4),
('Jobs & Careers','jobs-careers','Employment, internships and career opportunities','briefcase-business',array['job','opportunity']::public.listing_type[],5),
('Property & Accommodation','property-accommodation','Property sales, rentals and accommodation','house',array['property']::public.listing_type[],6),
('Events & Bookings','events-bookings','Event venues, vendors and bookable experiences','calendar-days',array['event','service']::public.listing_type[],7),
('Food & Hospitality','food-hospitality','Restaurants, caterers, food vendors and hotels','utensils',array['business','product','service']::public.listing_type[],8),
('Transport & Automotive','transport-automotive','Drivers, logistics, vehicle sales and repairs','car-front',array['business','service','product']::public.listing_type[],9),
('Learning & Training','learning-training','Schools, tutors, courses and training providers','graduation-cap',array['business','service','professional','opportunity']::public.listing_type[],10),
('Health & Wellness','health-wellness','Clinics, wellness providers and fitness services','heart-pulse',array['business','service','professional']::public.listing_type[],11),
('Agriculture & Supply','agriculture-supply','Farmers, produce, suppliers and wholesalers','sprout',array['business','product','service']::public.listing_type[],12)
on conflict(slug) do nothing;

insert into public.locations(state,lga,is_pilot) values
('Kaduna','Birnin Gwari',true),('Kaduna','Chikun',true),('Kaduna','Giwa',true),('Kaduna','Igabi',true),
('Kaduna','Ikara',true),('Kaduna','Jaba',true),('Kaduna','Jema’a',true),('Kaduna','Kachia',true),
('Kaduna','Kaduna North',true),('Kaduna','Kaduna South',true),('Kaduna','Kagarko',true),('Kaduna','Kajuru',true),
('Kaduna','Kaura',true),('Kaduna','Kauru',true),('Kaduna','Kubau',true),('Kaduna','Kudan',true),
('Kaduna','Lere',true),('Kaduna','Makarfi',true),('Kaduna','Sabon Gari',true),('Kaduna','Sanga',true),
('Kaduna','Soba',true),('Kaduna','Zangon Kataf',true),('Kaduna','Zaria',true)
on conflict do nothing;

-- Create a private Supabase Storage bucket named timuverse-listings separately.
