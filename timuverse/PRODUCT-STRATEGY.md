# Timuverse — Product Strategy & Implementation Plan

## Product commitment
- **Brand and product ambition:** International from the outset; Timuverse is not a Nigeria-only brand or platform.
- **Initial operating market:** Kaduna State, Nigeria. Build local density and prove trust, discovery and resolution workflows there before expanding into other Nigerian locations and international markets.
- **Coverage principle:** The product architecture should support multiple countries, currencies, phone formats, languages where needed, and country-specific location hierarchies. Only advertise live coverage where listings and operations genuinely exist.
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

## Initial Nigeria launch operating principles
- For the first operating market, support Nigerian states/FCT, Nigerian phone formats and NGN pricing. Keep country, currency, phone and location rules configurable so other markets can be added without redesigning the platform.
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


## Property & housing network — core ecosystem vertical

Timuverse must support property discovery and property operations across all Nigerian states and the FCT, while building initial supply density in Kaduna. Property is a first-class vertical, not a small subcategory.

### Property inventory
- Residential: houses, duplexes, flats, apartments, mini-flats, studios, rooms, self-contained units, shared accommodation and student housing.
- Land: plots, residential land, commercial land and agricultural land.
- Commercial/industrial: shops, offices, warehouses, factories, event/venue spaces and other commercial premises.
- Flexible stays: shortlets, serviced apartments, furnished stays, guest houses and hotels where appropriate.
- Listing purposes: rent, sale, lease, shortlet, shared accommodation and managed property.

### Property participants
- Tenants, buyers, sellers and people seeking short stays.
- Individual landlords and property owners.
- Independent agents, estate surveyors/valuers where relevant, agencies and broker networks.
- Property managers, facility managers and estate managers.
- Developers and property companies.
- Student accommodation providers and co-living operators.

### Property workflows
- Detailed property pages: type, purpose, state/LGA/neighbourhood, rent or sale price, payment period, deposit/fees where disclosed, bedrooms, bathrooms, amenities, availability status, media, inspection arrangements and last-confirmed date.
- Agent/agency/manager profiles with declared service areas, contact channels, portfolio, response record, claims and verification status.
- One property may have multiple authorised representatives, but each representative's authority must be recorded and reviewed. Prevent duplicate listings and clearly identify the responsible advertiser.
- Property seeker requests: users specify area, budget, type, timing and requirements; matching agents can respond with suitable options.
- Viewing/inspection request workflow, enquiry tracking, saved properties and alerts.
- Owner/manager update prompts to confirm availability and price. Expire or de-rank stale inventory rather than leaving unavailable properties appearing current.
- Neighbourhood pages with transport, amenities, local services, community reports and area context. Do not publish exact private residential coordinates.
- Property education: inspection checklists, rental fee explanations, title-document awareness and scam reporting. Educational material must not be represented as legal/title verification.

### Property trust and anti-fraud
- Separate phone/contact confirmation, identity review, agency/business-document review, ownership/mandate review and customer reputation. Never imply one check proves all the others.
- Require the submitter to declare whether they are owner, landlord-authorised agent, agency, developer or manager.
- Request evidence of authority for high-risk property claims before applying a stronger badge. Restrict access to submitted identity/title documents; never expose them publicly.
- User reports for duplicate, unavailable, misleading price, false ownership, impersonation and suspected fraud.
- No guarantee of ownership/title, no handling of rent/deposits/escrow in the early product, and no promise that a listing is fraud-proof.
- Prominent safety guidance: inspect in person, independently verify ownership and the advertiser's authority, obtain written terms, and do not pay unverified personal accounts.

## Community and real-time local intelligence

Community should be a recurring reason to open Timuverse, not an unmoderated gossip wall.

- Local feeds and groups by neighbourhood, LGA, city and state.
- Everyday gist, questions, recommendations, polls, events, public notices and community initiatives.
- Time-sensitive updates: traffic/road closures, power and water outages, weather impacts, public transport changes, safety advisories, local incidents and service disruptions.
- Every update carries location scope, observation time, submission time, source/author type and status: unverified, corroborated, official/source-confirmed, resolved or expired.
- Crowd confirmation should not be confused with official confirmation. Show the number/type of confirmations and preserve correction history.
- Expire time-sensitive reports automatically; prompt users to update or mark resolved.
- Official announcements should show their source. Avoid algorithmically amplifying unverified emergency claims.
- Moderation queue, report/block, rate limits, anti-spam, impersonation controls, appeal process and human escalation for urgent or harmful content.
- Never publish a person's exact home location, private contact details, identity documents or sensitive allegations.

## The defensible advantage: a local trust-and-resolution network

Features alone are copyable. The moat must be accumulated execution and trusted local data:
1. **Verified supply graph:** businesses, professionals, property agents/managers and properties linked by actual service areas and declared authority.
2. **Freshness graph:** last-confirmed availability, pricing, opening status, response activity and listing quality.
3. **Outcome and reputation graph:** genuine enquiries, completed interactions, customer feedback and dispute outcomes, with safeguards against review manipulation.
4. **Neighbourhood knowledge graph:** locally tagged amenities, transport, service access, community updates and area guides with source and time context.
5. **Demand graph:** anonymised and aggregated search gaps, budgets, requested services and unmet needs to help businesses understand demand. Never sell personal request histories or precise location trails.
6. **Cross-vertical network effects:** a property seeker can discover movers, cleaners, electricians, internet providers and neighbourhood updates; a local discussion can lead to a verified service or property connection.
7. **Distribution loop:** every business, agent, property page, useful community update and completed request has a shareable link that brings new visitors back to the local network.

Competitors can copy interface features. It is harder to reproduce years of accurate local inventory, verified provider relationships, responsive community contributors, reliable update histories and demonstrated successful outcomes. Do not claim the platform is impossible to copy.

## Competitive property positioning

PropertyPro and Nigeria Property Centre already offer property listings, agent/agency discovery, filters, agent profiles and enquiry tools. Timuverse must not compete merely by adding houses to a directory. Its differentiation should be:
- Connect property search with local businesses, services, neighbourhood knowledge and community updates.
- Let seekers post structured requirements and receive relevant responses from authorised agents/managers.
- Show listing freshness and response reliability, not just promotional placement.
- Build a reusable profile and reputation across property and other local services, while keeping role-specific verification clear.
- Make the product useful before a move (area research), during a move (property and agent search) and after a move (utilities, repairs, transport, local community).
- Start with quality coverage and response standards, not inflated property counts.

## Security, privacy and resilience baseline

Security is a release requirement, not a later enhancement. Before public accounts, private messages, property documents or live community publishing:
- Use Supabase Auth with secure session handling, email/phone confirmation where appropriate, MFA for administrators and privileged staff, and least-privilege roles.
- Enable and test Row Level Security on every exposed table. Default deny; grant only the minimum operations. Owners must never be able to self-approve listings, change verification, read another user's private requests or alter moderation/audit records.
- Keep Supabase service-role keys, API secrets and moderation credentials server-side only. Never put them in GitHub Pages JavaScript or public repository files. Public anon keys may be used only with correct RLS and restricted permissions.
- Put privileged actions behind server-side Edge Functions or trusted backend endpoints; validate input server-side, enforce authorisation and rate limits, and use abuse controls/CAPTCHA where appropriate.
- Protect uploads: private buckets for identity/title documents; public bucket only for approved listing media; MIME/signature validation, extension allowlists, size limits, generated object names, malware scanning where available, signed short-lived access URLs for private files and ownership checks.
- Use HTTPS, secure headers/CSP, dependency updates, secret scanning, audit logging for admin actions, backups and tested restore procedures.
- Rate-limit login, enquiries, listing submissions, reviews, reports and community posting. Add idempotency/duplicate controls where needed.
- Minimise personal data. Collect location only with clear consent, use approximate area for recommendations, never display exact device coordinates, restrict retention and provide data access/correction/deletion workflows.
- Create incident response procedures for account takeover, data exposure, fraudulent property listings, harmful community posts and service outages.
- Run security tests before launch: RLS tests with anonymous, normal-user, owner, agent/manager, moderator and admin roles; upload tests; abuse/rate-limit tests; backup restore test; and vulnerability/dependency review.
- Maintain a privacy notice, terms, community rules, property safety guidance and data-processing/vendor agreements. Assess obligations under the Nigeria Data Protection Act and NDPC guidance; seek qualified legal/privacy advice for operational compliance.

## National coverage strategy

Timuverse is an international product, not a Nigeria-only service. Its architecture should support multiple countries and their location hierarchies from the start. Operational coverage must remain truthful: launch with dense, accurate clusters in Kaduna, expand across Nigeria as supply and operations mature, then enter additional countries deliberately. Never imply that a location has active listings, verified providers or local support until those capabilities genuinely exist.

## Updated implementation sequence

1. **Now — visible intake and validation:** property listing/request forms, agent and manager recruitment, community submission review, clear international positioning, Kaduna pilot supply-building and manual verification.
2. **Backend foundation:** production Supabase project, migrations, Auth, role model, RLS tests, private/public storage separation, admin review tools, logs and backups. Do not connect live personal data until tested.
3. **Property MVP:** property-specific data model, agent/agency/manager profiles, authorised representative links, listings, availability updates, seeker requests, saved searches and contact/inspection enquiries.
4. **Community MVP:** authenticated posts, local groups, comments/reactions, location and timestamp metadata, moderation queue, reports, block/mute, expiry and official-source labels.
5. **Resolution and retention:** provider/agent matching, quote workflows, alerts, enquiry inbox, genuine reviews and outcome tracking.
6. **Scale:** add state-by-state operations, mobile PWA improvements, business tools and monetisation after the quality and response metrics justify them.

## Current implementation status update
The GitHub Pages frontend now includes a property information section and property listing/property-seeker request intake forms, plus expanded community update messaging. These forms route submissions to existing Formspree inboxes for manual review. They do not yet create searchable live property inventory, agent accounts, automated matching, real-time community posts or a secure property-management backend. The existing Supabase SQL foundation is a starting point only; it must be deployed, reviewed, extended and security-tested before production use.


## Community distribution, external posts and support

### Community product direction
Timuverse Community is intended to become an open, location-aware Nigerian community for public conversations, questions, recommendations, local updates, events, polls and useful opportunities. It should not be a Twitter clone or an unmoderated gossip wall. Timuverse owns the canonical post and discussion; external platforms are distribution channels that bring people back to the original conversation.

### Cross-platform sharing
- Every public Timuverse post should have a stable, shareable permalink and appropriate Open Graph title, description and image metadata.
- Support native device sharing where available, plus direct share links for X, Facebook, WhatsApp and Telegram, and a copy-link fallback.
- Prioritise WhatsApp for practical Nigerian word-of-mouth distribution, X for public conversations and discovery, and Facebook for neighbourhood/business communities. Do not make the product dependent on one platform.
- Allow users to submit a public external post URL. Show an attributed link card and source link by default; use an official embed only when the platform permits it and the required access is available.
- Never scrape private accounts, bypass access controls, or copy protected media without permission. Clearly label external material and distinguish it from original Timuverse posts.
- Direct OAuth cross-posting, account synchronisation and deeper X/Facebook API integrations are later capabilities subject to developer access, pricing, platform policies and user consent. Do not promise them as available until implemented and approved.

### Timuverse Assist and human support
- Assist should help users understand Timuverse listings, describe a need, discover relevant services, compare available options, prepare requests and navigate support.
- Answers and recommendations must be grounded in approved Timuverse records and current data. Never invent a business, provider, price, availability, verification status or successful match.
- Keep AI credentials and privileged operations server-side. Apply authentication/abuse controls where needed, log support cases safely, and minimise retained personal data.
- Provide an explicit handoff to a human. Transfer only the context needed and obtain consent before sharing personal information. A support inbox/case dashboard, assignment, status and follow-up workflow are required before promising staffed live chat.
- Until the backend and AI service are built, the website must clearly describe Assist as planned and offer the existing direct WhatsApp contact as the current human-support route.

### Community launch and safety
- Public reading may be open; posting, replying, reacting, reposting and voting should require an account.
- Start with posts, comments/replies, reactions, sharing, basic polls, topic/location tags, bookmarks and report/block. Add groups, following, quote-posts, trending and advanced discovery after moderation capacity is proven.
- Build moderation queues, rate limits, anti-spam and impersonation controls, appeals, correction history and content expiry for time-sensitive updates.
- Give each local update a location scope, observation time, source and status (unverified, corroborated, official/source-confirmed, resolved or expired). Do not amplify unverified emergency claims as confirmed facts.
- External sharing must always link to the original Timuverse post so comments, corrections and moderation remain in one canonical place.

### Distribution loop
A useful Timuverse post or listing is published → the author shares its permalink to WhatsApp, X or Facebook → recipients open the canonical Timuverse page → some join the discussion or contribute useful local knowledge → the network becomes more useful and shareable. Measure referred visits, registration/contribution conversion, share-to-open rate and repeat visits, not just share-button clicks.

### Current sharing/support implementation status
The current static page now has working outbound share links for the Timuverse landing page (native share where supported, X, Facebook, WhatsApp, Telegram and copy link), and a community contribution form can include an external public-post URL for manual review. This is not automated social cross-posting, OAuth integration, external-content embedding, or a live community feed. The Assist panel describes the planned grounded AI workflow; the current human contact is a direct WhatsApp link. No production AI assistant or staffed support inbox is live yet.


## Multi-page information architecture

The public Timuverse website is organised as a multi-page experience rather than one long scrolling landing page. Primary navigation links to dedicated pages:
- `index.html`: Home and current location/discovery entry point.
- `discover.html`: category taxonomy and discovery entry points.
- `ecosystem.html`: connected product pillars and how they reinforce one another.
- `property.html`: property vertical, participant types and safety guidance.
- `community.html`: community purpose, contribution routes, sharing and moderation expectations.
- `how-it-works.html`: user journey and current operating principles.
- `get-connected.html`: entry points for providers, seekers, property participants and community contributors.

Keep the shared navigation, visual system, footer and page metadata consistent. Each page should be independently maintainable as Timuverse grows. Forms and live data should be connected to the appropriate backend workflows; do not create placeholder controls that imply functionality that is not available. The existing intake forms remain on the homepage and are linked from relevant page actions. The dedicated pages are structured information architecture, not a claim that the full marketplace/community backend is live.
