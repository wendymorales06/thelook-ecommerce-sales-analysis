# TheLook Ecommerce — Análisis del Desempeño Comercial 2025

## 1. Descripción del proyecto

Análisis del desempeño comercial de TheLook Ecommerce durante el año 2025, utilizando SQL en Google BigQuery.

El objetivo es evaluar la distribución de las ventas por país y categoría de producto, analizar la evolución mensual de la facturación e identificar patrones relevantes para apoyar la toma de decisiones comerciales.

## 2. Problema de negocio

La dirección comercial necesita comprender el comportamiento de las ventas durante 2025 y responder las siguientes preguntas:

- ¿Qué países generan la mayor facturación?
- ¿Qué categorías de productos contribuyen más a las ventas?
- ¿Cómo evolucionó la facturación a lo largo del año?
- ¿Qué meses presentaron los mayores crecimientos o disminuciones?
- ¿Cómo se distribuyen los registros de pedidos según su estado?

## 3. Fuente de datos y alcance

- **Plataforma:** Google BigQuery.
- **Dataset:** `bigquery-public-data.thelook_ecommerce`.
- **Tabla principal:** `order_items`.
- **Tablas complementarias:** `users` y `products`.
- **Período analizado:** enero a diciembre de 2025.
- **Fecha de referencia:** `created_at`.
- **Criterio de ventas:** `status = 'Complete'`.
- **Métrica de facturación:** `SUM(sale_price)`.

**Consideración:** El reporte de distribución por estado incluye todos los registros de 2025, independientemente de su estado. Los reportes de ventas consideran únicamente los registros con estado `Complete`.

## 4. Reportes SQL desarrollados

### Reporte 00 — Distribución de registros por estado

**Objetivo:** identificar la cantidad de registros por estado y su participación sobre el total.

Indicadores:
- Cantidad de registros por estado.
- Total global de registros.
- Participación porcentual por estado.

**Resultados:**

| Estado | Registros | Participación |
|---|---:|---:|
| Shipped | 11,901 | 30.81 % |
| Complete | 9,522 | 24.65 % |
| Processing | 7,669 | 19.85 % |
| Cancelled | 5,657 | 14.64 % |
| Returned | 3,882 | 10.05 % |
| **Total** | **38,631** | **100 %** |

### Reporte 01 — Desempeño de ventas por país

**Objetivo:** identificar los países con mayor facturación y su contribución a las ventas globales.

Indicadores:
- Ventas totales por país.
- Ventas globales.
- Participación porcentual.
- Ranking de países según facturación.

**Resultados destacados:**

| País | Ventas | Participación |
|---|---:|---:|
| China | $183,155.44 | 33.14 % |
| United States | $124,483.79 | 22.52 % |
| Brasil | $84,781.06 | 15.34 % |

**Facturación global:** $552,681.82.

China ocupa el primer lugar, con una participación del 33.14 % de la facturación total. Los tres principales países concentran aproximadamente el 71 % de las ventas.

### Reporte 02 — Desempeño de ventas por categoría

**Objetivo:** identificar las categorías que generan mayor facturación y volumen de unidades vendidas.

Indicadores:
- Ventas totales por categoría.
- Participación porcentual.
- Ranking de categorías.
- Unidades vendidas.
- Precio promedio de venta por unidad.

**Resultados destacados:**

| Categoría | Ventas | Participación |
|---|---:|---:|
| Outerwear & Coats | $65,570.30 | 11.86 % |
| Jeans | $58,717.80 | 10.62 % |
| Sweaters | $46,757.44 | 8.46 % |

Outerwear & Coats lidera la facturación, mientras que Intimates registra el mayor volumen de unidades vendidas, con 676 unidades.

Este resultado muestra que las categorías con mayor volumen de ventas no necesariamente son las que generan mayor facturación.

### Reporte 03 — Evolución mensual de ventas

**Objetivo:** analizar el comportamiento de la facturación y las unidades vendidas durante 2025.

Indicadores:
- Ventas totales por mes.
- Unidades vendidas.
- Participación mensual sobre las ventas anuales.
- Variación absoluta respecto al mes anterior.
- Variación porcentual respecto al mes anterior.
- Ranking mensual según facturación.

**Resultados destacados:**

| Indicador | Resultado |
|---|---:|
| Mayor facturación mensual | Diciembre — $55,663.12 |
| Menor facturación mensual | Febrero — $33,061.44 |
| Mayor crecimiento mensual | Marzo — 32.59 % |
| Mayor disminución mensual | Febrero — -16.96 % |

Diciembre registró la mayor facturación del año, mientras que febrero presentó el nivel más bajo. Marzo mostró la mayor recuperación porcentual respecto al mes anterior.

## 5. Técnicas SQL utilizadas

Durante el desarrollo de los reportes se aplicaron las siguientes técnicas:

- Consultas estructuradas mediante `CTE`.
- Relaciones entre tablas mediante `LEFT JOIN`.
- Agrupaciones con `GROUP BY`.
- Agregaciones con `SUM()` y `COUNT()`.
- Cálculos porcentuales con `SAFE_DIVIDE()`.
- Funciones de ventana con `OVER()`.
- Cálculos de ranking con `DENSE_RANK()`.
- Comparaciones entre períodos con `LAG()`.
- Extracción y formato de fechas con `EXTRACT()` y `FORMAT_DATE()`.

## 6. Validación y consistencia de resultados

Se realizó una conciliación entre la facturación global del reporte por país y la suma de las ventas mensuales.

| Validación | Resultado |
|---|---:|
| Facturación global por país | $552,681.82 |
| Suma de ventas mensuales | $552,681.82 |
| Diferencia | $0.00 |

La conciliación confirma que ambos reportes presentan el mismo total anual, utilizando el mismo período, filtro de
