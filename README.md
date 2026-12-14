# ANÁLISIS DEL DESEMPEÑO COMERCIAL – THELOOK ECOMMERCE 2025
## 1. Descripción del proyecto

Proyecto de análisis de datos comerciales de TheLook Ecommerce, desarrollado con SQL en Google BigQuery y Excel.

El análisis evalúa el desempeño comercial durante 2025, considerando la distribución geográfica de la facturación, el comportamiento de las categorías de productos y la evolución mensual de las ventas.

Se busca transformar los datos en información útil para identificar los principales mercados, categorías y períodos de actividad comercial.

## 2. Objetivo de negocio

Analizar el desempeño comercial de TheLook Ecommerce durante 2025, identificando los principales mercados y categorías generadores de facturación, su participación en las ventas totales y la evolución mensual de los ingresos, con el propósito de evaluar la distribución y concentración de las ventas y proporcionar información relevante para la planificación comercial.

## 3. Fuente de datos y alcance

**Plataforma:** Google BigQuery.

**Dataset:** `bigquery-public-data.thelook_ecommerce`

**Tablas utilizadas:**
- `order_items`: registros de ventas y estados de las órdenes.
- `users`: información geográfica de los clientes.
- `products`: información y categorías de productos.

**Período analizado:** enero – diciembre de 2025.

**Criterio de facturación:** registros con estado `Complete`.

**Métrica principal:** suma del campo `sale_price`.

## 4. Preguntas de negocio

El análisis busca responder las siguientes preguntas:

1. ¿Qué países generan la mayor facturación y qué participación representan sobre el total?
2. ¿Qué nivel de concentración existe entre los tres principales mercados?
3. ¿Qué categorías generan la mayor facturación?
4. ¿Qué categorías registran el mayor volumen de unidades vendidas?
5. ¿Cómo evolucionó la facturación durante los 12 meses de 2025?
6. ¿Qué meses presentaron los mayores incrementos y descensos en la facturación?

## 5. Herramientas y técnicas utilizadas

**Herramientas:**
- Google BigQuery: consultas y análisis de datos mediante SQL.
- Microsoft Excel: análisis complementario y construcción del Dashboard.
- GitHub: documentación y publicación del proyecto.

**Técnicas SQL:**
- Common Table Expressions (CTEs).
- JOIN y LEFT JOIN.
- GROUP BY y funciones de agregación.
- CASE WHEN.
- SAFE_DIVIDE.
- Funciones de ventana: LAG y DENSE_RANK.
- EXTRACT y FORMAT_DATE.
- Cálculo de participación porcentual y variaciones mensuales.

## 6. Principales resultados

**Desempeño comercial anual**

| Indicador | Resultado |
|---|---:|
| Facturación total | $552,681.82 |
| Unidades vendidas | 9,522 |
| Average Selling Price (ASP) | $58.04 |
| Países con ventas | 13 |
| Categorías analizadas | 26 |

**Desempeño geográfico**

- China lideró la facturación con $183,155.44 (33.14%).
- United States ocupó el segundo lugar con $124,483.79 (22.52%).
- Brasil registró $84,781.06 (15.34%).
- Los tres principales mercados concentraron aproximadamente el 71% de la facturación anual.

**Desempeño por categoría**

- Outerwear & Coats lideró la facturación con $65,570.30.
- Jeans ocupó el segundo lugar con $58,717.80.
- Intimates registró el mayor volumen de unidades vendidas, con 676.

**Evolución mensual**

- Diciembre registró la mayor facturación: $55,663.12.
- Febrero presentó la menor facturación: $33,061.44.
- Marzo registró el mayor crecimiento porcentual mensual: 32.59%.
- Durante el último trimestre se observaron tres meses consecutivos de crecimiento.

## 7. Dashboard en Excel



El análisis se complementó con un Dashboard interactivo de Excel que presenta:

- Total Revenue.
- Units Sold.
- Average Selling Price.
- Countries with Sales.
- Revenue by Country.
- Revenue by Category.
- Monthly Revenue Trend.

El Dashboard permite visualizar la distribución de la facturación y comparar el comportamiento comercial desde distintas perspectivas.

## 8. Estructura del repositorio

```text
thelook-ecommerce-sales-analysis/
│
├── Documentacion/
│   └── 03_evolucion_mensual.md
│
├── SQL/
│
├── Excel/
│   └── TheLook_Ecommerce_Sales_Analysis_2025.xlsx
│
└── README.md
```

## 9. Conclusión

El análisis permitió identificar los principales mercados y categorías generadores de facturación, así como los períodos de mayor y menor actividad comercial durante 2025.

Los resultados muestran una concentración importante de los ingresos en tres mercados y diferencias entre las categorías que lideran la facturación y aquellas que destacan por volumen de unidades.

Este proyecto demuestra la aplicación de SQL para el análisis de datos comerciales y Excel para la construcción de herramientas de visualización orientadas a la toma de decisiones.

---

**Proyecto desarrollado como parte de mi portafolio de análisis de datos.**
