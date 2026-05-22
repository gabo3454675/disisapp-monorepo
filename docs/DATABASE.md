# Base de datos MARFYL (separada de DISIS)

MARFYL **no debe** usar la misma PostgreSQL que el sistema DISIS. Así evitas borrar o mezclar datos de producción.

## Regla

| Sistema | Base de datos |
|---------|----------------|
| DISIS (legacy) | La que ya tenías (no tocar desde MARFYL) |
| **MARFYL** | **Nueva** instancia / base vacía |

El backend comprueba `DATABASE_URL` al arrancar. Si detecta nombres típicos de DISIS (`disis_db`, `disis_user`, etc.), **no inicia** y muestra este documento.

Para desactivar la comprobación (no recomendado):

```env
MARFYL_SKIP_DATABASE_GUARD=true
```

---

## Opción A — PostgreSQL local con Docker (recomendado en desarrollo)

Desde la raíz del proyecto:

```bash
pnpm db:docker
```

Eso levanta Postgres en el puerto **5433** (no interfiere con otro Postgres en 5432).

Luego configura `backend/.env`:

```env
DATABASE_URL="postgresql://marfyl:marfyl_dev@localhost:5433/marfyl_db?schema=public"
```

Inicializa esquema y datos demo:

```bash
pnpm db:setup
```

---

## Opción B — PostgreSQL local instalado

```sql
CREATE DATABASE marfyl_db;
CREATE USER marfyl_user WITH ENCRYPTED PASSWORD 'tu_password_seguro';
GRANT ALL PRIVILEGES ON DATABASE marfyl_db TO marfyl_user;
```

`backend/.env`:

```env
DATABASE_URL="postgresql://marfyl_user:tu_password_seguro@localhost:5432/marfyl_db?schema=public"
```

```bash
cd backend
pnpm exec prisma generate
pnpm exec prisma migrate deploy
pnpm prisma:seed
```

---

## Opción C — Neon / Supabase / Render (nube)

1. Crea un **proyecto nuevo** (no reutilices el de DISIS).
2. Copia la connection string.
3. Pégala en `backend/.env` como `DATABASE_URL`.
4. En Render: servicio **PostgreSQL** dedicado `marfyl-db` (ver `render.yaml`).

```bash
cd backend
pnpm exec prisma migrate deploy
pnpm prisma:seed
```

---

## Comandos útiles (raíz)

| Comando | Descripción |
|---------|-------------|
| `pnpm db:docker` | Levanta Postgres solo para MARFYL (puerto 5433) |
| `pnpm db:docker:down` | Detiene el contenedor |
| `pnpm db:setup` | `migrate deploy` + seed en la BD configurada en `.env` |

---

## Importante

- **No** copies el `DATABASE_URL` del `.env` de DISIS a MARFYL.
- Las migraciones de MARFYL crean tablas desde cero en la **nueva** base; no afectan DISIS.
- El seed crea org **MARFYL Demo**, Monddy y El Rancho solo en **tu** base MARFYL.
