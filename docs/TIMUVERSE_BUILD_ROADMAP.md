# Timuverse — Full Kaduna Discovery Platform

## Product decision
- First release: full discovery platform.
- Pilot geography: Kaduna State, all 23 LGAs.
- Listing types: businesses, services, professionals, products, jobs, property, opportunities and events.
- Basic listings remain free. Optional paid visibility may be introduced later and must be labelled sponsored.
- Legitimate informal/home businesses and individual professionals are eligible; CAC registration is not a prerequisite for a basic listing.
- Existing Google Business Profile/Maps links may be referenced, but Timuverse must not imply affiliation or verification it has not performed.

## Current state
The public landing page is hosted at https://joedean-hub.github.io/Luxaim-Digital/timuverse.html.
It is currently a front-end pilot with category overview, founder service listings, location helper and submission/request forms. It does not yet have a live searchable listings database, user accounts, business dashboards or moderation console. Formspree submissions have not been independently end-to-end tested.

## Build sequence
### Stage 1 — Data foundation
- Create the initial Supabase/PostgreSQL schema.
- Add listing types, category taxonomy and Kaduna LGA seed data.
- Add row-level security for approved public listings, owner access, favourites, reviews, enquiries, reports and admin moderation.

### Stage 2 — Public discovery
- Build a real Explore page backed only by approved records.
- Search titles/descriptions and filter by listing type, category, state, LGA and area.
- Add listing detail pages, media gallery, contact actions and report-listing flow.
- Show honest empty states; never fabricate businesses or reviews.

### Stage 3 — Accounts and submissions
- Add sign-up/sign-in and owner profiles.
- Support listing submissions, multiple images, preview, edit and resubmission.
- Add enquiry/request workflow and user favourites.

### Stage 4 — Moderation and trust
- Admin-only review queue and listing controls.
- Granular labels: contact confirmed, owner confirmed, location confirmed, Google listed, credentials checked.
- Report handling, duplicate checks, consent audit, expiry/reconfirmation.
- Never publish private residential addresses without explicit permission.

### Stage 5 — Expansion and sustainability
- Add opportunity/property-specific fields and filters.
- Add sponsored placements only after organic discovery works.
- Track approved listings, active LGAs, search-to-contact actions, enquiries and reports.
- Expand beyond Kaduna after the pilot has useful supply and repeat visitors.

## Supabase setup checklist
1. Create a Supabase project and keep its project URL and anon/publishable key available.
2. Run supabase/migrations/001_initial_schema.sql in the Supabase SQL Editor.
3. Create a private Storage bucket named timuverse-listings and configure access policies before uploads.
4. Configure an admin user through trusted Supabase app metadata (role = admin). Never let users assign their own admin role.
5. Add the project URL and anon key to frontend configuration. Never commit service-role keys.
6. Test anonymous reads, owner submissions/edits, moderation protection, reports and enquiries before public launch.

## Important implementation notes
- GitHub Pages cannot securely perform privileged moderation by itself. Admin actions must be enforced by Supabase RLS and trusted server-side role metadata.
- Do not allow anonymous users broad direct write access to the listings table. Use authenticated submissions or a server-side function with validation and rate limiting.
- This migration is a foundation, not a production launch certification. Test it in a fresh Supabase project before collecting real user data.
- No credentials, live database project or production backend are configured by this repository change.
