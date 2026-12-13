-- =====================================================
-- REPORTE 02: DESEMPEÑO DE VENTAS POR CATEGORÍA
-- Objetivo: identificar las categorías con mayor facturación,
-- unidades vendidas y precio promedio por unidad.
-- =====================================================

SELECT 
      P.category,
      ROUND(SUM(oi.sale_price), 2) AS ventas,
      ROUND(SAFE_DIVIDE(SUM(oi.sale_price), SUM(SUM(oi.sale_price)) OVER()) * 100, 2) AS PCT_PARTICIPACION,
      DENSE_RANK() OVER(ORDER BY SUM(oi.sale_price) DESC) AS ranking ,
      COUNT(oi.product_id) AS total_productos_vendidos,
      ROUND(SAFE_DIVIDE(SUM(oi.sale_price), COUNT(oi.product_id)), 2) AS precio_promedio_unidad
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi  
LEFT JOIN `bigquery-public-data.thelook_ecommerce.products` AS P
ON oi.product_id = P.id
WHERE EXTRACT(YEAR FROM oi.created_at) = 2025
AND oi.status = 'Complete'
GROUP BY p.category
ORDER BY ranking ASC
;
