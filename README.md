# USOF Fullstack (Dockerized)

This bundles your **backend** (`backend/`) and **frontend** (`frontend/`) and wires them together with MySQL.
The frontend is already configured to call `http://localhost:3000` (see `frontend/src/const.js`), which matches the backend service.

## Prereqs

- Docker and Docker Compose installed

## Quick Start

```bash
# from this folder
docker compose up --build
```

Open:
- API: http://localhost:3000/health (should return `{ ok: true }`)
- AdminJS (if enabled): http://localhost:3000/admin
- Swagger (if enabled): http://localhost:3000/docs
- Frontend: http://localhost:8080/

### Default DB credentials (from docker-compose)
- DB: `usof` on host `db` port `3306`
- User: `usof` / `usofpass` (root: `root` / `rootpass`)

The backend container reads `.env` in `backend/`. You can edit it or copy `.env.example`.

> **Note**: On first start the backend will auto-initialize Sequelize models and tables. If your project includes seed data, you can run it by exec'ing into the backend container:
>
> ```bash
> docker compose exec backend npm run seed
> ```

## Useful Commands

```bash
# Stop
docker compose down

# Reset DB (deletes data volumes)
docker compose down -v

# Rebuild after code changes
docker compose up --build
```

## Production build option (optional)

To serve a static build instead of webpack-dev-server:
1. Build the frontend inside its container and copy `build/` out, or run locally:
   ```bash
   cd frontend && npm install && npm run build
   ```
2. Serve `frontend/build` with any static server or Nginx, and keep `backend` + `db` from compose.

## Notes

- CORS is already enabled in the backend (`app.use(cors())`), so the dev frontend at `http://localhost:8080` can access the API on `http://localhost:3000`.
- If you run the frontend on a different host/port, update `frontend/src/const.js` accordingly.
- Environment variables required by the backend:
  - `PORT`, `DB_HOST`, `DB_NAME`, `DB_USER`, `DB_PASS`, `JWT_KEY`, `SALT`
  - Optional: `EMAIL_USER`, `EMAIL_PASS` if you use email features.
```

