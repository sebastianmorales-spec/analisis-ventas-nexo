-- =====================================================
-- Proyecto: Análisis de ventas 2025 — Distribuidora Nexo
-- Motor: SQLite
-- Tablas: ventas (ventas_2025.csv) y metas (metas_2025.csv)
-- =====================================================

-- 1. Venta total del año
SELECT SUM(Monto_CLP) AS venta_total
FROM ventas;

-- 2. Ventas por mes (substr toma "AAAA-MM" de la fecha)
SELECT substr(Fecha, 1, 7) AS mes,
       SUM(Monto_CLP)      AS venta_mes
FROM ventas
GROUP BY mes
ORDER BY mes;

-- 3. Cumplimiento anual de meta por vendedor
--    Primero sumamos la venta real por mes y vendedor,
--    luego la cruzamos con su meta y comparamos el total del año
WITH real AS (
    SELECT substr(Fecha, 1, 7) AS Mes, Vendedor, SUM(Monto_CLP) AS venta
    FROM ventas
    GROUP BY Mes, Vendedor
)
SELECT r.Vendedor,
       SUM(r.venta)                                         AS venta_anual,
       SUM(m.Meta_CLP)                                      AS meta_anual,
       ROUND(SUM(r.venta) * 100.0 / SUM(m.Meta_CLP), 1)     AS cumplimiento_pct
FROM real r
JOIN metas m
  ON m.Mes = r.Mes AND m.Vendedor = r.Vendedor
GROUP BY r.Vendedor
ORDER BY cumplimiento_pct DESC;

-- 4. Participación de cada categoría en la venta total
SELECT Categoria,
       ROUND(SUM(Monto_CLP) * 100.0 / (SELECT SUM(Monto_CLP) FROM ventas), 1) AS participacion_pct
FROM ventas
GROUP BY Categoria
ORDER BY participacion_pct DESC;
