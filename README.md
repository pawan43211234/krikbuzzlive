# Krikbuzz Live  🏏

**Krikbuzz Live** is a web-based cricket match centre built with React, Vite, Node.js, Express, Socket.IO and Supabase.

The application brings match scores, ball-by-ball commentary, a scorecard, fan chat, over-based points, a leaderboard and match information together in one responsive interface.

## Live application

🌐 **[Open Krikbuzz Live](https://krikbuzz-live-g9ht.onrender.com/)**

## Features

- **Live match centre** — displays runs, wickets, overs and run rate.
- **Ball-by-ball commentary** — follows each recorded delivery.
- **Scorecard** — presents batting information calculated from match deliveries.
- **Live updates** — Socket.IO sends new match events to connected browsers.
- **Reconnect support** — clients can request deliveries after their last received sequence.
- **Fan chat** — visitors can send messages in the match room.
- **Over predictions and leaderboard** — visitors take part in a points-based match activity and view scores.
- **Match Q&A** — provides answers to supported questions using stored match information.

The current hosted project uses a simulated demo match feed.

## Technology stack

| Layer | Technology |
| --- | --- |
| Frontend | React 18, Vite 6, CSS |
| Backend | Node.js, Express 4 |
| Real-time communication | Socket.IO |
| Database | Supabase PostgreSQL |
| Request validation | Zod |
| Hosting | Render |

## System architecture

Krikbuzz Live uses a three-layer architecture:

1. **Frontend:** React displays the match centre and handles visitor interactions.
2. **Backend:** Express provides REST endpoints, while Socket.IO delivers real-time match and chat events.
3. **Database:** Supabase PostgreSQL stores match details, ball records, chat messages and prediction results.

The backend also runs the demo match simulator and serves the production frontend.

See [ARCHITECTURE.md](./ARCHITECTURE.md) for the component diagram, data flow, database structure and deployment architecture.

## Repository structure

```text
krikbuzzlive/
├── client/
│   └── src/
│       ├── main.jsx
│       └── style.css
├── server/
│   └── index.js
├── supabase/
│   └── migrations/
├── tests/
├── index.html
├── vite.config.js
├── package.json
├── render.yaml
├── .env.example
├── README.md
└── ARCHITECTURE.md
```

## Run the project locally

### Requirements

- Node.js 22
- npm
- A Supabase project

### 1. Clone the repository

```bash
git clone https://github.com/pawan43211234/krikbuzzlive.git
cd krikbuzzlive
npm install
```

### 2. Configure environment variables

Create a local `.env` file using the example:

```bash
cp .env.example .env
```

Configure the following values:

| Variable | Description |
| --- | --- |
| `PORT` | Express server port (defaults to 4000) |
| `SUPABASE_URL` | Supabase project URL |
| `SUPABASE_ANON_KEY` | Supabase publishable/anon key |

Keep environment files and credentials private. Do not commit real keys to GitHub.

### 3. Set up the database

Apply the SQL files in `supabase/migrations/` in numerical order:

1. `001_initial_schema.sql`
2. `002_demo_ball_rpc.sql`
3. `003_guest_mode_no_auth.sql`
4. `004_remove_auth_profiles.sql`

### 4. Start the development servers

```bash
npm run dev
```

Vite serves the frontend and proxies API and Socket.IO requests to the Express server.

### 5. Build and run the production version

```bash
npm run build
npm start
```

## API overview

| Method | Endpoint | Description |
| --- | --- | --- |
| GET | `/api/health` | Application health check |
| GET | `/api/matches` | Retrieve available matches |
| GET | `/api/matches/:id/score` | Retrieve innings score summary |
| GET | `/api/matches/:id/balls` | Retrieve ball-by-ball records |
| GET | `/api/matches/:id/chat` | Retrieve recent chat messages |
| POST | `/api/matches/:id/chat` | Submit a chat message |
| POST | `/api/matches/:id/predictions` | Submit an over prediction |
| GET | `/api/matches/:id/leaderboard` | Retrieve leaderboard scores |
| POST | `/api/matches/:id/ask` | Ask a question about match data |

## Real-time events

- The client emits `join-match` with a match ID and its last received delivery sequence.
- The server sends `ball` events for new and replayed deliveries.
- The server sends `chat` events when a message is posted in the match room.

## Deployment

The project is configured for Render through [render.yaml](./render.yaml).

| Setting | Value |
| --- | --- |
| Build command | `npm install && npm run build` |
| Start command | `npm start` |
| Health check | `/api/health` |
| Hosting | Render Web Service |

**Live website:** [https://krikbuzz-live-g9ht.onrender.com/](https://krikbuzz-live-g9ht.onrender.com/)

## Project submission

For a project demonstration, use the live application link above and refer to [ARCHITECTURE.md](./ARCHITECTURE.md) for the system design. The match feed in the current version is simulated demo data.

