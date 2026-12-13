-- =====================================================
-- REPORTE 03: EVOLUCIÓN MENSUAL DE VENTAS
-- Objetivo: analizar la evolución de la facturación,
-- unidades vendidas y variaciones mensuales durante 2025.
-- =====================================================





WITH proceso_ventas AS (

SELECT 
      EXTRACT(MONTH FROM created_at) AS Mes,
      FORMAT_DATE('%B', DATE(created_at)) AS nombre_mes,
      ROUND(SUM(sale_price), 2) AS ventas,
      COUNT(product_id) AS unidades_vendidas,
      ROUND(SAFE_DIVIDE(SUM(sale_price), SUM(SUM(sale_price)) OVER()) * 100, 2) AS PARTICIPACION_PCT
FROM `bigquery-public-data.thelook_ecommerce.order_items` 
WHERE EXTRACT(YEAR FROM created_at) = 2025
AND status ='Complete'
GROUP BY mes,
         nombre_mes
ORDER BY mes ASC
)
SELECT 
       mes,
       nombre_mes,
       ventas,
       unidades_vendidas,
       PARTICIPACION_PCT,
       ROUND(ventas - LAG(ventas) OVER(ORDER BY mes), 2) AS variacion_absoluta,
       ROUND(SAFE_DIVIDE(ventas - LAG(ventas) OVER(ORDER BY mes), LAG(ventas) OVER(ORDER BY mes )) * 100,2) AS vaciacion_pct,
       DENSE_RANK() OVER(ORDER BY ventas DESC) AS ranking_ventas 
      
FROM proceso_ventas
ORDER BY mes 


