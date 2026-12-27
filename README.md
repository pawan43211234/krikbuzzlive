# Krikbuzz Live

Real-time cricket match centre with React, Express, Socket.IO and Supabase.

## Local setup
1. Copy `.env.example` to `.env` and add your Supabase URL and publishable key.
2. Run `npm install`.
3. Run `npm run dev`.

The API listens on port 4000 and Vite on 5173. The `demo` match simulator inserts a delivery every three seconds when Supabase is configured.

## Important production notes
- Set a long random `JWT_SECRET` only if using local JWT auth; this starter validates Supabase Auth access tokens directly.
- Configure `SUPABASE_URL`, `SUPABASE_ANON_KEY`, and optional `GEMINI_API_KEY` in Render.
- Supabase Realtime is not used for delivery fan-out; Socket.IO is the live transport.
- For production, use a trusted AI moderation provider and server-side database credentials/RPCs for simulator writes, prediction locking/scoring, and admin provisioning. Never expose a service-role key in the browser.

See `.env.example` for configuration.
