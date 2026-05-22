# MARFYL

Plataforma SaaS multi-tenant: **backend** (NestJS + Prisma) y **frontend** (Next.js).

Raíz del proyecto: carpeta **`marfyl project`**.

## Estructura

```
marfyl project/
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
- PostgreSQL **propia** (no la de DISIS) — ver [docs/DATABASE.md](./docs/DATABASE.md)

## Base de datos (distinta a DISIS)

```bash
pnpm install
pnpm db:docker
copy backend\.env.example backend\.env
# DATABASE_URL con puerto 5433 (ver .env.example)
pnpm db:setup
```

## Inicio rápido

```bash
copy frontend\.env.example frontend\.env.local
# NEXT_PUBLIC_API_URL=http://localhost:3001/api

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
| `pnpm db:docker` | Postgres solo MARFYL (puerto 5433) |
| `pnpm db:setup` | Migraciones + seed |
| `pnpm smoke:prod` | Health check API (`SMOKE_API_URL`) |

## Despliegue

Ver [RENDER_DEPLOY.md](./RENDER_DEPLOY.md) y [render.yaml](./render.yaml).

## Separación de DISIS

- Usa una `DATABASE_URL` **nueva** en `backend/.env` (nunca la de DISIS).
- El backend bloquea URLs que parezcan la base legacy de DISIS al arrancar.
