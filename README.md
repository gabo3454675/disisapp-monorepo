# MARFYL

Plataforma SaaS multi-tenant: **backend** (NestJS + Prisma) y **frontend** (Next.js).

## Estructura

```
MARFYL/
├── backend/          @marfyl/backend
├── frontend/         @marfyl/frontend
├── docs/             documentación activa + docs/archive (histórico)
├── scripts/          smoke tests, utilidades
├── render.yaml       Blueprint Render
└── RENDER_DEPLOY.md  guía de despliegue
```

## Requisitos

- Node.js >= 18
- pnpm >= 8 (`corepack enable` o `npx pnpm@9`)
- PostgreSQL

## Inicio rápido

```bash
pnpm install

# Backend
copy backend\.env.example backend\.env
cd backend
pnpm exec prisma generate
pnpm exec prisma migrate dev
pnpm prisma:seed   # opcional

# Frontend
copy frontend\.env.example frontend\.env.local
# NEXT_PUBLIC_API_URL=http://localhost:3001/api

# Desde la raíz
cd ..
pnpm dev
```

| Servicio  | URL |
|-----------|-----|
| API       | http://localhost:3001/api |
| Frontend  | http://localhost:3003 |

## Scripts (raíz)

| Script | Descripción |
|--------|-------------|
| `pnpm dev` | Backend + frontend en paralelo |
| `pnpm build` | Compila ambos |
| `pnpm smoke:prod` | Health check contra API (variable `SMOKE_API_URL`) |

## Despliegue

Ver [RENDER_DEPLOY.md](./RENDER_DEPLOY.md) y [render.yaml](./render.yaml).

## Renombrar carpeta del repo

Si la carpeta local aún se llama `disisapp-monorepo`, cierra Cursor y ejecuta:

```powershell
cd "c:\Users\glong\Desktop\MARFYL-RESTRUCTURACION"
Rename-Item -LiteralPath "disisapp-monorepo" -NewName "MARFYL"
```

Luego abre `MARFYL` como workspace.

## Migración desde DISIS

Si tenías tablas `disis_*` o `vehicle_inspections`, aplica migraciones:

```bash
cd backend && pnpm exec prisma migrate deploy
```

La migración `20260521120000_remove_legacy_disis_davean` las elimina de la base de datos.
