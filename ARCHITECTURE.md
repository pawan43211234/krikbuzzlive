# Krikbuzz Live — Architecture

## 1. Project overview

Krikbuzz Live is a web-based cricket match centre built with React, Node.js, Express, Socket.IO and Supabase PostgreSQL.

**Live application:** [https://krikbuzz-live-g9ht.onrender.com/](https://krikbuzz-live-g9ht.onrender.com/)

The application brings match scores, ball-by-ball commentary, chat, over-based points and match information into one browser interface.

## 2. High-level architecture

```mermaid
flowchart TB
    Browser[Browser — React application]
    Express[Node.js + Express API]
    Socket[Socket.IO server]
    Simulator[Demo match simulator]
    Database[(Supabase PostgreSQL)]
    Render[Render hosting]

    Browser -->|HTTP requests| Express
    Browser <-->|Real-time events| Socket
    Express -->|Read and write data| Database
    Simulator -->|Store demo deliveries| Database
    Express -->|Publish match events| Socket
    Render -. hosts .-> Browser
    Render -. runs .-> Express
```

The frontend communicates with the backend through HTTP requests and Socket.IO. The backend reads and writes application data in Supabase. In production, Express also serves the built frontend.

## 3. Frontend

The frontend is developed with React and Vite.

| File | Responsibility |
| --- | --- |
| `index.html` | HTML entry point |
| `client/src/main.jsx` | React interface, application state, API requests and Socket.IO client |
| `client/src/style.css` | Layout, styling and responsive presentation |
| `vite.config.js` | Vite configuration and development proxy |

The frontend loads match information from the API, displays score and commentary updates, and provides chat, points, leaderboard and Q&A interfaces. A browser-generated guest identifier associates visitor activity.

## 4. Backend

The backend is implemented in `server/index.js` using Node.js and Express. Socket.IO is attached to the same HTTP server.

Main responsibilities:
- Provide REST API endpoints for match information and visitor interactions.
- Read and write match, delivery, chat and prediction records.
- Validate incoming chat and prediction request data.
- Broadcast new delivery and chat events to connected clients.
- Replay later delivery records when a client reconnects.
- Run the demo match simulator.
- Serve the production frontend build.

### REST API

| Method | Route | Purpose |
| --- | --- | --- |
| GET | `/api/health` | Hosting health check |
| GET | `/api/matches` | List matches |
| GET | `/api/matches/:id/score` | Calculate innings score |
| GET | `/api/matches/:id/balls` | Read delivery records |
| GET | `/api/matches/:id/chat` | Read recent chat |
| POST | `/api/matches/:id/chat` | Submit a chat message |
| POST | `/api/matches/:id/predictions` | Submit an over selection |
| GET | `/api/matches/:id/leaderboard` | Read leaderboard results |
| POST | `/api/matches/:id/ask` | Ask about match data |

## 5. Real-time communication

Socket.IO provides communication between the browser and server.

1. The browser connects and emits `join-match` with the match ID and last received delivery sequence.
2. The server joins the client to the match room.
3. The server retrieves later delivery records and sends them to the client.
4. New delivery records are broadcast using the `ball` event.
5. New chat messages are broadcast using the `chat` event.

The delivery sequence allows the frontend to continue from the latest known point after reconnecting.

## 6. Demo match data flow

The server-side simulator creates demo deliveries and stores them in Supabase. The database function `append_demo_ball(payload)` records each delivery and evaluates points for completed overs.

```mermaid
sequenceDiagram
    participant Simulator
    participant Server as Express server
    participant DB as Supabase
    participant Socket as Socket.IO
    participant Client as React client

    Simulator->>Server: Generate delivery
    Server->>DB: Store delivery
    DB-->>Server: Saved delivery
    Server->>Socket: Publish ball event
    Socket-->>Client: ball event
    Client->>Client: Refresh score and commentary
```

The current hosted version uses a simulated demo match feed.

## 7. Database design

Supabase PostgreSQL stores the application's data.

| Table | Description |
| --- | --- |
| `matches` | Match information, teams, status and venue |
| `balls` | Ball-by-ball delivery records and scoring details |
| `chat_messages` | Visitor chat messages and timestamps |
| `predictions` | Over selections and points |

Database setup is maintained in `supabase/migrations/`.

### Migration files

1. `001_initial_schema.sql` — creates the initial database tables and policies.
2. `002_demo_ball_rpc.sql` — creates the function used to add demo deliveries and score completed overs.
3. `003_guest_mode_no_auth.sql` — updates chat and prediction data for guest access.
4. `004_remove_auth_profiles.sql` — removes the unused profile table and related auth trigger.

## 8. Guest interaction model

The application does not use a login or signup screen. A guest identifier is generated in the browser and sent with chat and prediction requests. The display name is used when presenting visitor activity.

Supabase policies and permissions support public match-data reads and guest chat and prediction submissions.

## 9. Deployment architecture

The application is hosted as a Render web service using `render.yaml`.

**Build command**
```bash
npm install && npm run build
```

**Start command**
```bash
npm start
```

The production build is served by Express. The same Node.js service handles the REST API and Socket.IO connections. Render uses `/api/health` as the service health-check route.

Environment configuration:
- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`
- `PORT`

Credentials are configured in the hosting environment and are not stored in the repository.

## 10. Summary

Krikbuzz Live follows a three-layer architecture:

- **Presentation layer:** React and Vite provide the browser interface.
- **Application layer:** Node.js, Express and Socket.IO handle requests and real-time events.
- **Data layer:** Supabase PostgreSQL stores match, delivery, chat and prediction data.

Render hosts the production application. The architecture separates the user interface, application logic, real-time communication and persistent data responsibilities.
