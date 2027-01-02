# Timuverse — Product Strategy & Implementation Plan

## Product commitment
- **Market:** Nigeria only (NG-only). Initial launch market: Kaduna State.
- **Beneficiaries:** Consumers and businesses/professionals equally.
- **Competitive advantage:** A connected local ecosystem, not a standalone directory.
- **Promise:** Find it. Connect. Get it done.
- **Location-first onboarding:** On every visit, show the welcome/location prompt immediately. Ask visitors to use device location or manually select a Nigerian state, LGA and neighbourhood. Use approximate area for local recommendations; never publish precise device coordinates. If the visitor declines, manual selection and browsing remain available.
- **Local depth:** Support all 36 Nigerian states and the FCT in the data model, but prioritise verified supply density in Kaduna before claiming nationwide coverage.
- **Supply inclusion:** Legitimate registered businesses, informal traders, home businesses, market sellers, online sellers, independent professionals, freelancers, artisans and community organisations. Do not require a website or CAC registration for a basic listing.
- **Access:** Free basic discovery/listing; optional paid upgrades and clearly labelled sponsored placements. Payment must never buy verification or fake reputation.

## Connected product pillars
1. **Discover:** Search and browse businesses, products, services, professionals, property, events, public services and opportunities.
2. **Resolve:** Customer requests, provider matching, quotations, comparison and enquiry follow-up.
3. **Trust:** Contact confirmation, owner claims, optional document checks, listing freshness, authentic reviews, reports and moderation. Verification identity and service quality remain separate.
4. **Community:** Neighbourhood gist, questions, recommendations, polls, local updates, events and groups. Moderate before publication; label unverified reports; provide block/report tools; prohibit doxxing and harassment.
5. **Business:** Business profiles, catalogues, enquiry inbox, quote responses, service areas, promotions and analytics.
6. **Opportunities:** Jobs, apprenticeships, internships, training, scholarships, freelance work and business opportunities with source and closing-date information.
7. **Watch:** Saved searches and relevant alerts for listings, jobs, apartments, products and provider responses.

## Coverage taxonomy
Cover all legitimate business and service types, including retail, food, fashion, beauty, health, education, agriculture, transport, automotive, property, home repair, construction, technology, professional services, finance, legal, events, hospitality, wholesale, manufacturing, logistics, personal services, entertainment, sports, travel, pets, NGOs and public/community services. Provide an "Other / describe what you need" route so the taxonomy never excludes a legitimate Nigerian business.

## Build order
### Foundation
- Mobile-first, low-data website/PWA.
- Consent-first location onboarding and manual Nigerian location selection.
- Accurate profiles, broad categories, search, location filters and map links.
- Listing submission, review, approval, reporting and basic analytics.
- Data quality, duplicate checks and clear listing status.

### Connections
- Resolve requests and provider quotations.
- Enquiry tracking and response reminders.
- Customer feedback after real interactions.
- Business profile management and simple catalogue.

### Retention
- Moderated Community feed and local groups.
- Polls, questions, recommendations, events and local updates.
- Saved searches and opt-in alerts.

### Expansion
- Opportunities, product price comparisons, advanced business tools and payment integrations only after demand, safety and operational readiness are proven.

## Do not build prematurely
- Own maps infrastructure, logistics fleet, ride-hailing, wallet/escrow, full video platform, complex AI assistant, native apps before usage justifies them, or paid ranking that undermines relevance.
- Do not launch empty categories as if coverage exists.
- Do not present static sample listings or submissions as a live searchable database.
- Do not claim a community feed is live until there is a real moderated publishing backend.

## Nigerian market operating principles
- NG-only listings, Nigerian states/FCT, Nigerian phone formats and NGN pricing by default.
- WhatsApp/phone contact, low-bandwidth pages, compressed media and shareable listing URLs.
- Accept informal and home-based businesses; a website is not required.
- Consent-based location; allow manual location choice.
- Keep public addresses optional and protect private home locations.
- Distinguish verified identity, owner-claimed, contact-confirmed and customer-reviewed status.
- Make all sponsored content visibly labelled.

## Kaduna launch focus
- Build strong listing density in Kaduna North, Kaduna South and Chikun first; expand to Igabi and Zaria when supply and demand justify it.
- Keep all 23 Kaduna LGAs available in the location model, but do not imply every area is already covered.
- Recruit and verify businesses in priority categories before broad promotion.

## Measures
Track useful search success, zero-result searches, request response rate, time to first response, quote coverage, successful connections, customer satisfaction, 7/30-day repeat use, referrals, business retention, listing freshness and moderation response time. Registered users and raw listing counts are not success by themselves.

## Current implementation truth
The current static GitHub Pages frontend is an early discovery/onboarding experience. Formspree handles listing, request and community-review submissions. It is not yet a live authenticated marketplace, public community feed, provider quotation system or production notification platform. Those capabilities require backend implementation, database migrations, authentication, moderation workflows and testing before being advertised as live.
