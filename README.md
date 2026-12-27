# Krikbuzz Live
Mobile-first cricket match centre built with React, Vite, Express, Socket.IO and Supabase.

## Features
- Supabase email/password authentication and profile roles
- Always-on demo match simulator (one ball every three seconds)
- Sequenced delivery history and Socket.IO replay after reconnect
- Scorecard, ball-by-ball commentary, fan chat, predictions and leaderboard
- Match Q&A derived from stored ball data
- Render deployment configuration

## Local development
1. Copy `.env.example` to `.env`.
2. Set `SUPABASE_URL` and `SUPABASE_ANON_KEY`.
3. Run `npm install`, then `npm run dev`.
4. Open the Vite URL shown in the terminal.

## Database
Migrations live in `supabase/migrations`. The schema and demo-ball RPC have already been applied to the connected Supabase project.

## Deploy
Render service: https://dashboard.render.com/web/srv-dcokjfsipgvc73fqk790
Set the environment variables from `.env.example`. Do not put a Supabase service-role key in the browser or commit secrets.

## Known limitations before production evaluation
- The current moderation implementation is a small deterministic starter filter, not a full LLM moderation service.
- Commentary is generated from delivery fields with deterministic templates; configure an LLM provider to meet a strict generative-AI requirement.
- The simulator is a single Render process. Multi-instance fan-out requires Redis adapter/pub-sub and a single simulator leader.
- Promote a trusted account to admin through a secure Supabase SQL operation; never let users self-assign admin roles.
- Add load tests and contract tests before claiming the 50-client/1-second requirement.
