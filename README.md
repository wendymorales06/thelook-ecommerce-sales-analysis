# TheLook Ecommerce — Análisis del Desempeño Comercial 2025

## 1. Objetivo del proyecto

Evaluar el desempeño comercial de TheLook Ecommerce durante el año 2025 para comprender la distribución de los ingresos por país y categoría de producto, identificar los segmentos comerciales de mayor contribución y analizar la evolución mensual de las ventas.

El análisis busca generar información útil para apoyar la planificación comercial y la toma de decisiones empresariales.

## 2. Problema de negocio

La dirección comercial necesita comprender el comportamiento de las ventas durante 2025 y responder las siguientes preguntas:

- ¿Qué países generan la mayor facturación?
- ¿Qué categorías de productos contribuyen más a las ventas globales?
- ¿Cómo evolucionó la facturación a lo largo del año?
- ¿Qué meses presentaron los mayores crecimientos o disminuciones?
- ¿Cómo se distribuyen los registros de productos según sus diferentes estados?

## 3. Fuente de datos y alcance

- **Plataforma:** Google BigQuery.
- **Dataset:** `bigquery-public-data.thelook_ecommerce`.
- **Tabla principal:** `order_items`.
- **Tablas complementarias:** `users` y `products`.
- **Período de análisis:** enero a diciembre de 2025.
- **Fecha de referencia:** `created_at`.
- **Criterio para las ventas:** `status = 'Complete'`.
- **Métrica de facturación:** `SUM(sale_price)`.

El análisis de distribución de estados incluye todos los registros de 2025, independientemente de su estado.

## 4. Reportes SQL desarrollados

### Reporte 01 — Desempeño de ventas por país

**Pregunta de negocio:** ¿Qué países generan la mayor facturación?

Indicadores:
- Ventas totales por país.
- Ventas globales.
- Participación porcentual de cada país.
- Ranking de países según facturación.

Técnicas SQL utilizadas:

`LEFT JOIN`, `GROUP BY`, `SUM()`, `SAFE_DIVIDE()`, funciones de ventana y `DENSE_RANK()`.

### Reporte 02 — Desempeño de ventas por categoría

**Pregunta de negocio:** ¿Qué categorías de productos generan mayor facturación y volumen de ventas?

Indicadores:
- Ventas totales por categoría.
- Participación porcentual sobre las ventas globales.
- Ranking de categorías.
- Unidades vendidas.
- Precio promedio de venta por unidad.

Técnicas SQL utilizadas:

`LEFT JOIN`, `GROUP BY`, `SUM()`, `COUNT()`, `SAFE_DIVIDE()` y `DENSE_RANK()`.

### Reporte 03 — Evolución mensual de ventas

**Pregunta de negocio:** ¿Cómo evolucionó el desempeño de las ventas durante 2025?

Indicadores:
- Ventas totales por mes.
- Unidades vendidas por mes.
- Participación porcentual de cada mes sobre las ventas anuales.
- Variación absoluta respecto al mes anterior.
- Variación porcentual respecto al mes anterior.
- Ranking de meses según facturación.

Técnicas SQL utilizadas:

`EXTRACT()`, `FORMAT_DATE()`, `SUM()`, `COUNT()`, `SAFE_DIVIDE()`, `LAG()` y `DENSE_RANK()`.

## 5. Hallazgos preliminares

A partir de los resultados obtenidos:

- China fue el país con mayor facturación.
- Outerwear & Coats fue la categoría con mayores ventas.
- Diciembre registró la mayor facturación mensual.
- Febrero presentó la menor facturación mensual.
- Marzo registró el mayor crecimiento porcentual respecto al mes anterior.
- Febrero presentó la mayor disminución porcentual respecto al mes anterior.

Estos hallazgos describen los resultados observados. Se requieren análisis complementarios para identificar las causas de los cambios en las ventas.

## 6. Validación y consistencia de los datos

Está pendiente realizar una conciliación entre las ventas globales obtenidas en el reporte por país y la suma de las ventas mensuales.

Ambos reportes deberían presentar el mismo total anual cuando utilizan los mismos filtros, período y definición de ventas.

Esta validación debe completarse antes de considerar finalizado el proyecto.

## 7. Próximas etapas

1. Validar la consistencia de los resultados entre los tres reportes SQL.
2. Documentar las consultas definitivas y las definiciones de los indicadores.
3. Desarrollar un dashboard ejecutivo en Power BI.
4. Elaborar conclusiones y recomendaciones comerciales basadas en los resultados validados.
5. Publicar el proyecto en GitHub como parte del portafolio profesional de análisis de datos.
