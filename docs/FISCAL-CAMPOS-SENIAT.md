# Matriz de campos fiscales SENIAT — MARFYL

Referencia para libro de ventas (art. 76), libro de compras y retenciones IVA.

## Emisor (organización)

| Campo SENIAT | Modelo Prisma | Obligatorio | Notas |
|--------------|---------------|-------------|-------|
| RIF | `Organization.taxId`, `FiscalProfile.taxId` | Sí | Formato J/G/E + dígitos |
| Razón social | `Organization.legalName` | Sí | |
| Tipo contribuyente | `FiscalProfile.taxpayerType` | Sí | ORDINARIO, ESPECIAL, FORMAL |
| Contribuyente especial | `Organization.isSpecialTaxpayer` | No | Flag operativo |
| Agente retención | `FiscalProfile.isWithholdingAgent` | No | |
| Sujeto retención | `FiscalProfile.isSubjectToWithholding` | No | |

## Ventas (factura / libro ventas)

| Campo SENIAT | Modelo | Obligatorio |
|--------------|--------|-------------|
| Fecha operación | `Invoice.issueDate`, `LibroVentaLine.issueDate` | Sí |
| RIF comprador | `Customer.taxId` → `LibroVentaLine.customerTaxId` | Sí si gravada |
| Tipo documento | `Invoice.fiscalDocumentType` | Sí |
| Nº factura | `Invoice.fiscalInvoiceNumber` | Sí |
| Nº control | `Invoice.controlNumber` | Recomendado |
| Base exenta | `Invoice.baseExempt` | Sí |
| Base general 16% | `Invoice.baseGeneral` | Sí |
| Base reducida 8% | `Invoice.baseReduced` | Si aplica |
| IVA causado | `Invoice.ivaAmount` | Sí |
| Total | `Invoice.totalAmount` | Sí |

## Compras (gasto / libro compras)

| Campo SENIAT | Modelo | Obligatorio |
|--------------|--------|-------------|
| RIF proveedor | `Supplier.taxId` | Sí |
| Nº factura proveedor | `Expense.supplierInvoiceNumber` | Sí |
| Nº control | `Expense.supplierControlNumber` | Recomendado |
| Bases / IVA | `Expense.base*`, `Expense.ivaAmount` | Sí |
| Retención practicada | `Expense.withholdingIvaAmount`, `RetencionIVA` | Si agente |

## Período y cierre

| Campo | Modelo |
|-------|--------|
| Período año/mes | `FiscalPeriod.year`, `month` |
| Estado | OPEN, CLOSING, CLOSED |
| Hash integridad | `FiscalPeriod.integrityHash` |
| Declaración IVA | `Declaracion_IVA` + `totals` JSON |
