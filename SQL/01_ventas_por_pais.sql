-- =====================================================
-- REPORTE 01: DESEMPEÑO DE VENTAS POR PAÍS
-- Objetivo: identificar los países con mayor facturación,
-- su participación sobre las ventas globales y su ranking.
-- =====================================================


WITH metricas_venta AS (

SELECT 
      u.country,
      ROUND(SUM(oi.sale_price), 2) AS ventas,
      ROUND(SUM(SUM(oi.sale_price)) OVER (), 2) AS ventas_globales,
      ROUND(SAFE_DIVIDE(SUM(oi.sale_price), SUM(SUM(oi.sale_price))OVER()) *100, 2) AS pct_participacion_global


FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
LEFT JOIN `bigquery-public-data.thelook_ecommerce.users`  AS u
ON oi.user_id = u.id
WHERE EXTRACT(YEAR FROM oi.created_at) = 2025
AND status ='Complete'                                                                       
GROUP BY u.country
)
SELECT 
      country,
      ventas,
      ventas_globales,
      pct_participacion_global,
      DENSE_RANK() OVER(ORDER BY ventas DESC ) AS ranking_paises 

FROM metricas_venta
;
