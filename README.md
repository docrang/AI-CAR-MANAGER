# AI-CAR-MANAGER (Link-style, Multi-tenant)

This is a minimal scaffold for the vehicle dispatch manager.
- Backend: FastAPI (see `backend/`)
- Frontend: React + Vite (see `frontend/`)
- Tenant configs: see `tenant-configs/` (`CRMS_TJ.json` included)

## Quick Start
1) Create a PostgreSQL database and update `backend/.env` (see `.env.example`).
2) Apply SQL: `backend/migrations/001_init.sql`
3) (Optional) Seed data for CRMS_TJ (admins and vehicles) – see your setup notes.
4) Run backend: `uvicorn app.main:app --host 0.0.0.0 --port 8000`
5) Frontend: set `VITE_API_URL` in `frontend/.env`, then `npm i && npm run dev`.
