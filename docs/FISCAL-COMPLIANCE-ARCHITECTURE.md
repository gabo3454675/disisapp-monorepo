# Arquitectura de cumplimiento fiscal (Venezuela)

Sistema diseñado como **motor de cumplimiento**, no solo calendario visual. Las capas están separadas para que una actualización legal no rompa el producto.

## Capas

| Capa | Responsabilidad | Implementación |
|------|-----------------|----------------|
| Identidad fiscal | RIF, tipo contribuyente, retención, actividad, sucursales | `FiscalProfile` + campos en `Organization` |
| Normativa versionada | Norma, artículo, vigencia, fuente, prioridad | `FiscalNorm`, `FiscalNormVersion` |
| Eventos | Hechos del negocio (venta, compra, cierre, sync) | `FiscalDomainEvent` + `FiscalEventsService` |
| Validación preventiva | Antes de guardar operaciones | `FiscalValidationService` |
| Alertas | Severidad, regla, bloqueo | `FiscalComplianceAlert` + hub computado |
| Auditoría | Antes/después, usuario, regla | `FiscalAuditLog` |
| Sincronización | Calendario SENIAT, normas, BCV | `FiscalSyncRun` + JSON `docs/FISCAL-CALENDARIO-REGLAS.json` |

## Fuente única de verdad

- **Rule engine**: `FiscalRuleEngineService` — perfil, modo diagnóstico/operativo, normas vigentes por fecha.
- **Calendario**: `FiscalCalendarService` — vencimientos; no duplicar lógica en frontend.
- **Hub API**: `GET /fiscal/compliance/hub` — agrega calendario, alertas, salud y modo en una respuesta.

## Modos

- **DIAGNOSTIC**: perfil incompleto (RIF, razón social, tipo contribuyente, actividad económica).
- **OPERATIONAL**: motor aplica reglas y calendario SENIAT con confianza.

El frontend muestra `FiscalDiagnosticBanner` cuando `mode === DIAGNOSTIC`.

## API principal

```
GET  /fiscal/compliance/hub?year=&month=
POST /fiscal/compliance/validate
POST /fiscal/compliance/events
GET  /fiscal/compliance/audit
GET  /fiscal/compliance/norms
POST /fiscal/compliance/norms/sync
POST /fiscal/calendario/sync?force=true   # calendario + normas versionadas
```

## Versionado de reglas

Al sincronizar desde JSON:

1. No se edita in-place una versión activa.
2. Se marca la versión anterior como `SUPERSEDED` con `validTo`.
3. Se crea `FiscalNormVersion` nueva con `validFrom` y se enlaza a `FiscalCalendarRule.normVersionId`.

## Flujo de eventos

```mermaid
flowchart LR
  subgraph transaccional
    V[Venta / Compra]
    C[Cierre período]
  end
  subgraph motor
    E[FiscalEventsService]
    R[FiscalRuleEngineService]
    A[FiscalAuditService]
  end
  subgraph salida
    H[Compliance Hub]
    AL[Alertas]
  end
  V --> E
  C --> E
  E --> A
  E --> R
  R --> AL
  R --> H
```

## Migración

```bash
cd backend
npx prisma migrate deploy
npx prisma generate
```

Migración: `20260521160000_fiscal_compliance_layers`.

## Próximos pasos recomendados

1. Emitir eventos desde `FiscalEngineService` en cada venta/compra/cierre.
2. Persistir alertas críticas en `FiscalComplianceAlert` desde validaciones bloqueantes.
3. Job scheduler para sync BCV y recordatorios (`FiscalSchedulerService`).
4. Panel `/fiscal` consumiendo el mismo hub.
