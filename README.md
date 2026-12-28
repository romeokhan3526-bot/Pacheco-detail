# Pacheco Details CMS (core version)
## Setup
1. Create a Supabase project. Run supabase/schema.sql in the SQL Editor.
2. Authentication > Sign In / Providers: turn OFF new user sign-ups.
3. Authentication > Users > Add user (the owner). Copy the user ID, then run:
   insert into admins values ('PASTE-USER-ID');
4. Put the project URL and anon key in config.js (public by design; RLS protects data). No .env file is needed. Never use service_role.
5. Deploy this folder to Netlify (drag and drop). Admin is at /admin.
6. Supabase Authentication > URL Configuration: set the Site URL and add https://YOUR-SITE/admin/ as a redirect URL.
7. Log in, open Website > Save draft, then Publish.

## Included
Login, logout, password reset; booking counts; editing of hero and section headings, services, prices, images and flyer, before/after, portfolio, contact, SEO title/description, accent colour; draft, preview, publish, restore; booking status, notes, search, filters, delete, CSV.

## Not included yet
Media library screen, design settings beyond accent colour, section drag-and-drop/hiding, editors for About cards, Why Choose Us, How It Works, footer text, social image/canonical/business data, website on/off, spam protection for bookings.

## Limits to know
- The hero photo is not editable yet. The static price table list and some fixed wording ("from $30" in search/social tags) can need manual edits.
- Search engines and social previews may see the built-in text, since content loads with JavaScript.
- Replacing an image uploads a new file; old files stay in Storage.

## Testing
Checked: JavaScript syntax; public page renders from built-in content without Supabase.
NOT tested: anything against a real Supabase project (login, reset, RLS, uploads, publishing, online bookings, admin screens). Test these before handover, including that a logged-out visitor cannot read bookings or the draft.

