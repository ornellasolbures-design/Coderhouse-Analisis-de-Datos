-- ============================================================
-- PRE-ENTREGA 4: CONSULTAS SQL DE NEGOCIO
-- Base de datos: Ventas_Tech_DB
-- Archivo: m4_consultas_negocio.sql
-- Motor: SQL Server (T-SQL)
-- ============================================================

USE Ventas_Tech_DB;
GO

-- ------------------------------------------------------------
-- CONSULTA 1: RESUMEN EJECUTIVO MENSUAL
-- Total facturado, cantidad de pedidos y ticket promedio
-- agrupados por mes.
-- ------------------------------------------------------------

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;
GO

-- ------------------------------------------------------------
-- CONSULTA 2: RANKING DE PRODUCTOS
-- Top 5 de productos por total facturado.
-- ------------------------------------------------------------

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;
GO

-- ------------------------------------------------------------
-- CONSULTA 3: CLIENTES RECURRENTES
-- Clientes con más de un pedido, cantidad de pedidos
-- y total gastado.
-- ------------------------------------------------------------

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC, total_gastado DESC;
GO

-- ------------------------------------------------------------
-- CONSULTA 4: PRODUCTOS POR ENCIMA / POR DEBAJO DEL PROMEDIO
-- Primero se calcula la facturación total por producto.
-- Luego se compara cada total con el promedio de esos totales.
-- ------------------------------------------------------------

WITH facturacion_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_por_producto
        ) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_con_promedio
FROM facturacion_por_producto
ORDER BY total_facturado DESC;
GO

-- ------------------------------------------------------------
-- HALLAZGOS
-- Los siguientes hallazgos corresponden a los 10 registros
-- de ejemplo del script M3 que preparamos anteriormente.
-- Si la base se reemplaza por los datos oficiales de Coderhouse,
-- estos comentarios deben revisarse según los resultados reales.
--
-- 1. El producto 1 registra la mayor facturación total:
--    $1.700.000.
--
-- 2. El producto 3 ocupa el segundo lugar, con una facturación
--    total de $1.240.000.
--
-- 3. Los cinco clientes del conjunto de ejemplo realizaron
--    más de un pedido; cada uno registra dos pedidos.
-- ------------------------------------------------------------
