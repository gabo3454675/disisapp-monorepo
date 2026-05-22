# Despliegue en Render — MARFYL

Dos **Web Services** (backend NestJS + frontend Next.js) y una **PostgreSQL**.

## Backend (NestJS)

| Campo | Valor |
|-------|--------|
| Root Directory | *(vacío = raíz del repo)* |
| Build Command | `pnpm install && pnpm --filter @marfyl/backend exec prisma generate && pnpm --filter @marfyl/backend build && cd backend && pnpm exec prisma migrate deploy` |
| Start Command | `cd backend && node dist/main.js` |

### Variables obligatorias

| Variable | Descripción |
|----------|-------------|
| `DATABASE_URL` | PostgreSQL (Internal URL de Render) |
| `JWT_SECRET` | Clave segura para JWT |
| `NODE_ENV` | `production` |
| `FRONTEND_URL` | URL pública del frontend, ej. `https://marfyl-frontend.onrender.com` |
| `CORS_ALLOWED_ORIGINS` | *(opcional)* Orígenes extra separados por coma |

### Variables opcionales (módulo dispatch / monedero legacy)

Solo si mantienes un servicio monolito externo:

| Variable | Descripción |
|----------|-------------|
| `DISIS_MONOLITH_URL` | URL base del monolito (sin `/api`) |
| `DISIS_DISPATCH_SHARED_SECRET` | Secreto compartido con el monolito |

---

## Frontend (Next.js)

| Campo | Valor |
|-------|--------|
| Build Command | `pnpm install && pnpm --filter @marfyl/frontend build` |
| Start Command | `cd frontend && pnpm start` |

### Variables obligatorias

| Variable | Descripción |
|----------|-------------|
| `NEXT_PUBLIC_API_URL` | URL del API **con** `/api`, ej. `https://marfyl-backend.onrender.com/api` |

Definir **antes del build**. Si falta, el cliente compila contra `localhost` y el login falla en producción.

---

## CORS

El backend usa `FRONTEND_URL`, `CORS_ALLOWED_ORIGINS` y permite hosts Render `marfyl-*-frontend*.onrender.com`.

---

## Smoke test post-deploy

```bash
set SMOKE_API_URL=https://marfyl-backend.onrender.com/api
pnpm smoke:prod
```

---

## Blueprint

Ver `render.yaml` en la raíz del repositorio.
