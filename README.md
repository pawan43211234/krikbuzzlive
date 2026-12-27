# Krikbuzz Live

Mobile-first cricket match centre built with React, Vite, Express, Socket.IO and Supabase.

## Features
- No login, signup, or account requirement; visitors enter as guests
- Always-on demo match simulator (one ball every three seconds)
- Sequenced delivery history and Socket.IO replay after reconnect
- Scorecard, ball-by-ball commentary, fan chat, predictions and leaderboard
- Match Q&A derived from stored ball data
- Render deployment configuration

Guest IDs are generated in the browser and stored locally so chat and predictions can be grouped by visitor. Guest mode is intended for a demo; it does not provide verified identities or account-level abuse prevention.

## Local development
1. Copy `.env.example` to `.env`.
2. Set `SUPABASE_URL` and `SUPABASE_ANON_KEY`.
3. Run `npm install`, then `npm run dev`.
4. Open the Vite URL shown in the terminal.

## Database
Migrations live in `supabase/migrations`. The schema and demo-ball RPC have been applied to the connected Supabase project.

## Deploy
Render service: https://dashboard.render.com/web/srv-dcokjfsipgvc73fqk790
Set the environment variables from `.env.example`. Do not put a Supabase service-role key in the browser or commit secrets.

## Known limitations before production evaluation
- Guest IDs are self-generated and can be changed or impersonated; do not use guest identity for sensitive actions.
- The current moderation implementation is a small deterministic starter filter, not a full LLM moderation service.
- Commentary is generated from delivery fields with deterministic templates; configure an LLM provider to meet a strict generative-AI requirement.
- The simulator is a single Render process. Multi-instance fan-out requires Redis adapter/pub/sub and a single simulator leader.
- Add load tests and contract tests before claiming the 50-client/1-second requirement.
