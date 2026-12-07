-- ============================================================
-- PRE-ENTREGA 5: CONSULTAS CON JOINS PARA EL PROYECTO RETAILPRO
-- Archivo: m5_consultas_joins.sql
-- Base de datos: Ventas_Tech_DB
-- Motor: SQL Server (T-SQL)
-- ============================================================

USE Ventas_Tech_DB;
GO

-- ------------------------------------------------------------
-- CONSULTA 1: VISTA BASE DEL PROYECTO (INNER JOIN)
-- Propósito: enriquecer cada venta con datos del cliente,
-- la ciudad, el producto y su categoría para analizar en Power BI.
-- ------------------------------------------------------------

SELECT
    v.fecha_venta AS fecha,
    c.id_cliente,
    c.nombre AS nombre_cliente,
    c.ciudad,
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria AS categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta, v.id_venta;

-- Hallazgo: la vista reúne cada operación con el cliente,
-- la ciudad y la categoría del producto, permitiendo analizar
-- la facturación por ubicación y tipo de producto.
GO

-- ------------------------------------------------------------
-- CONSULTA 2: CLIENTES SIN VENTAS (LEFT JOIN)
-- Propósito: detectar clientes registrados que todavía no
-- realizaron compras, para que el área de CRM pueda contactarlos.
-- ------------------------------------------------------------

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL
ORDER BY c.fecha_registro;

-- Hallazgo: en los datos de ejemplo no aparecen clientes sin
-- compras (0 registros); por lo tanto, CRM no tiene clientes
-- inactivos de este tipo para contactar según esta consulta.
GO

-- ------------------------------------------------------------
-- CONSULTA 3: PRODUCTOS SIN VENTAS (LEFT JOIN)
-- Propósito: encontrar productos del catálogo que no registran
-- ventas, para que el área de Producto revise su desempeño.
-- ------------------------------------------------------------

SELECT
    p.nombre_producto,
    cat.nombre_categoria AS categoria,
    p.precio
FROM productos AS p
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas AS v
    ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL
ORDER BY p.nombre_producto;

-- Hallazgo: en los datos de ejemplo no aparecen productos sin
-- ventas (0 registros); todo el catálogo tiene al menos una venta.
-- El área de Producto no identifica artículos sin movimiento
-- mediante este análisis.
GO

-- ------------------------------------------------------------
-- CONSULTA 4: CONSOLIDADO POR PERIODO (UNION ALL)
-- Propósito: comparar la facturación de la primera y la segunda
-- mitad del mes. La columna canal se genera como texto fijo;
-- no existe una columna canal en la tabla ventas de este esquema.
-- ------------------------------------------------------------

SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Primera quincena' AS canal
    FROM ventas
    WHERE DATEPART(DAY, fecha_venta) <= 15

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Segunda quincena' AS canal
    FROM ventas
    WHERE DATEPART(DAY, fecha_venta) > 15
) AS consolidado
GROUP BY canal
ORDER BY canal;

-- Hallazgo: con los 10 registros de ejemplo de junio de 2025,
-- la primera quincena factura $2.645.000 y la segunda $1.115.000.
-- La primera quincena concentra la mayor facturación del período.
GO

-- ============================================================
-- FIN DEL ARCHIVO
-- ============================================================
