# Traveling Himachal Pradesh

A Next.js full-stack starter for a Himachal Pradesh travel guide and booking platform.

## Stack
- Next.js App Router + TypeScript + Tailwind CSS
- Supabase Auth, PostgreSQL and Storage
- Server route handlers for bookings and weather
- Responsive destination pages, search, itinerary, account and admin areas

## Run locally
1. Install Node.js 20+.
2. Copy `.env.example` to `.env.local`.
3. Create a Supabase project and fill in the public URL/key.
4. Run the SQL in `supabase/schema.sql` in Supabase SQL Editor.
5. In Supabase Authentication settings, enable Email. Configure Google OAuth credentials and callback URL if Google sign-in is needed.
6. Run:
   ```bash
   npm install
   npm run dev
   ```
7. Open http://localhost:3000.

## Production setup
- Add the same environment variables to your hosting provider.
- Set `NEXT_PUBLIC_SITE_URL=https://himachaltravelguide.com`.
- Point the domain DNS to your hosting provider and configure HTTPS there.
- Add the deployed URL to Google Search Console and submit `/sitemap.xml`.
- Configure Supabase Auth redirect URLs for your production domain.
- Add the OpenWeather API key to enable live weather.
- Google Maps key is optional; destination maps use OpenStreetMap embeds by default.

## Important integration notes
- This repository is an implementation-ready starter, not a deployed production service. It cannot create Supabase, Google OAuth, weather, payment, email or hotel inventory credentials for you.
- Booking requests are stored with `pending` status. A booking is **not confirmed** until an administrator/provider verifies it.
- No card details are collected or stored. Connect a payment provider (such as Razorpay) on the server before accepting payments.
- Hotel availability and rates are not fabricated. The hotel page currently presents curated destination information and a booking enquiry workflow.
- To grant admin access, use a trusted Supabase server-side/admin process to set `app_metadata.role` to `admin`. Never expose the service-role key in browser code.
- Apply and test the included Row Level Security policies before launching. Review privacy, cancellation, tax and consumer-protection requirements for your business.

## Main routes
`/`, `/about`, `/destinations/[slug]`, `/sightseeing`, `/hotels`, `/packages`, `/itinerary`, `/weather`, `/contact`, `/account`, `/login`, `/signup`, `/admin`.

## Project structure
- `app/` pages and API route handlers
- `components/` shared UI
- `lib/` destination data and Supabase clients
- `supabase/schema.sql` database schema and RLS
