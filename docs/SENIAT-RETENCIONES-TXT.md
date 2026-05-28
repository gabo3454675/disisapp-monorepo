# Export TXT retenciones IVA (MVP MARFYL)

Formato tabulado para importación auxiliar. Ajustar según providencia vigente del SENIAT.

## Columnas

1. RIF agente retención  
2. RIF proveedor  
3. Período (YYYY-MM)  
4. Nº comprobante  
5. Base imponible  
6. IVA factura  
7. Monto retenido (75% IVA por defecto)  
8. Fecha operación (DD/MM/YYYY)

## Generación

`GET /api/fiscal/retenciones/export.txt?year=&month=`
