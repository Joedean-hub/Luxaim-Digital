# Timuverse

Timuverse is maintained as a self-contained product inside the Luxaim Digital repository.

## Entry point
- `index.html` — Timuverse homepage and current pilot directory.

## Product structure
- `assets/css/` — product stylesheets.
- `assets/js/` — product scripts and integrations.
- `assets/images/` — optimised listing and brand images.
- `assets/videos/` — short promotional and listing videos.
- `data/` — non-secret static data and taxonomy files.
- `pages/` — additional Timuverse pages.

## Deployment
The current GitHub Pages path is `/Luxaim-Digital/timuverse/`. The old `/Luxaim-Digital/timuverse.html` path redirects to this entry point for compatibility.

When Timuverse gets its own domain, deploy this folder as the site root and update environment-specific URLs and backend settings. Keep Supabase migrations and shared backend configuration in the repository-level `supabase/` folder.

Never put Supabase service-role keys, passwords, private contact data, or other secrets in this folder or any public repository file.
