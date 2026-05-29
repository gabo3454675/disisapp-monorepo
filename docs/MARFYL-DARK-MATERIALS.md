# MARFYL — Dark Materials y paletas

## Paletas

| Zona | Paleta | Accent | Base |
|------|--------|--------|------|
| App operativo (dashboard, sidebar) | A | Cashmere Yellow `#FFEE91` | Darkmoon `#222222` |
| Módulo fiscal (hub, libros) | A | Cashmere Yellow | Darkmoon |
| Marketing (`/empresa`, `/precios`, …) | B | Sunset Coral `#FFCAB5` | Black Granite `#1E1E1E` |
| Asistente IA (FAB + panel) | B | Sunset Coral | Black Granite |

## Efecto Dark Materials

### Estático (primera capa)
- Superficies en capas con gradiente vertical suave
- Borde superior luminoso (highlight)
- Textura de ruido muy sutil (`dm-surface-noise`)
- Sombras profundas + `backdrop-blur`

### Movimiento (como en el video de referencia)
- **Sin librería nueva** para el fondo animado
- Componente `DmAmbientMotion`: 3 orbes con `filter: blur` + `@keyframes` (`dm-orb-drift-*`)
- Barrido de luz en cards: `dm-surface-shimmer` (`dm-shimmer-sweep`)
- Respeta `prefers-reduced-motion`

### Librerías ya en el proyecto (opcionales por pantalla)
| Librería | Uso actual / posible |
|----------|----------------------|
| **CSS puro** | Paletas, orbes, shimmer, noise SVG |
| **Framer Motion** | Entradas de cards, FAB del asistente |
| **Magic UI** (`components/magic-ui/`) | `border-beam`, `meteors`, `spotlight`, `animated-grid-pattern` — no cableados al DS global aún |

No se instaló Three.js ni shaders WebGL: el movimiento del video se aproxima con orbes CSS (ligero y compatible con PWA).

## Uso en código

```tsx
import { DmSurface } from '@/components/ui/dm-surface';

<DmSurface zone="fiscal" elevation="md" className="p-6">
  …contenido…
</DmSurface>
```

Clases utilitarias: `dm-app-shell`, `dm-surface`, `dm-zone-fiscal`, `dm-zone-assistant`, `fiscal-hub-mesh`, `marketing-feature-card`.

Tokens: `frontend/src/lib/design/marfyl-palettes.ts` y variables CSS `--dm-a-*` / `--dm-b-*` en `globals.css`.

## Design system (ui-ux-pro-max)

- **Master:** `design-system/marfyl/MASTER.md`
- **Overrides por página:** `design-system/marfyl/pages/` (dashboard, expenses, pos, …)
- **Componentes admin:** `frontend/src/components/admin/` (`AdminPageShell`, `AdminCard`, `AdminChartCard`, `AdminStatCard`)

## Tema por defecto

Modo oscuro activo por defecto (alineado con Dark Materials). El usuario puede cambiar a claro con el toggle de tema.

### Modo claro

- `--dm-a-base` / `--background`: fondo cálido claro (cashmere muy suave), no Darkmoon.
- Shell app (`dm-app-shell`): usa `bg-background`; orbes `DmAmbientMotion` ocultos en claro.
- Cards fiscales (`fiscal-hub-card`): superficie blanca con borde cashmere; gradientes oscuros solo en `.dark`.
