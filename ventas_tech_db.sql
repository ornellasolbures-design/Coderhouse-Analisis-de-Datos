
-- ============================================
-- CHECKPOINT: SCRIPT SQL DE INGENIERIA DE DATOS
-- Base de datos: Ventas_Tech_DB
-- ============================================

-- CREAR Y SELECCIONAR LA BASE DE DATOS
IF DB_ID('Ventas_Tech_DB') IS NULL
BEGIN
    CREATE DATABASE Ventas_Tech_DB;
END;
GO

USE Ventas_Tech_DB;
GO

-- ============================================
-- 1. DROP: ELIMINAR TABLAS SI YA EXISTEN
-- ============================================

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;
GO

-- ============================================
-- 2. CREATE: CREAR LAS TABLAS
-- ============================================

CREATE TABLE categorias (
    id_categoria INT PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    ciudad VARCHAR(50),
    fecha_registro DATE NOT NULL
);

CREATE TABLE productos (
    id_producto INT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    activo BIT DEFAULT 1,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE ventas (
    id_venta INT PRIMARY KEY,
    id_cliente INT,
    id_producto INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    fecha_venta DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

GO

-- ============================================
-- 3. INSERT: INSERTAR REGISTROS
-- ============================================

-- CATEGORIAS (4 registros)

INSERT INTO categorias VALUES
(1, 'Computacion', 'Equipos y accesorios informaticos'),
(2, 'Telefonia', 'Telefonos y accesorios'),
(3, 'Audio', 'Equipos de sonido y auriculares'),
(4, 'Gaming', 'Productos para videojuegos');

-- CLIENTES (5 registros)

INSERT INTO clientes VALUES
(1, 'Ana Perez', 'ana@email.com', 'San Luis', '2025-01-10'),
(2, 'Juan Gomez', 'juan@email.com', 'La Punta', '2025-02-15'),
(3, 'Maria Lopez', 'maria@email.com', 'Mendoza', '2025-03-20'),
(4, 'Pedro Diaz', 'pedro@email.com', 'Cordoba', '2025-04-05'),
(5, 'Lucia Torres', 'lucia@email.com', 'San Luis', '2025-05-12');

-- PRODUCTOS (6 registros)

INSERT INTO productos VALUES
(1, 'Notebook Lenovo', 1, 850000.00, 10, 1),
(2, 'Mouse Logitech', 1, 25000.00, 50, 1),
(3, 'Smartphone Samsung', 2, 620000.00, 15, 1),
(4, 'Auriculares Sony', 3, 95000.00, 20, 1),
(5, 'Teclado Gamer', 4, 45000.00, 30, 1),
(6, 'Monitor LG', 1, 320000.00, 12, 1);

-- VENTAS (10 registros)

INSERT INTO ventas VALUES
(1, 1, 1, 1, 850000.00, '2025-06-01'),
(2, 2, 2, 2, 25000.00, '2025-06-03'),
(3, 3, 3, 1, 620000.00, '2025-06-05'),
(4, 4, 4, 1, 95000.00, '2025-06-07'),
(5, 5, 5, 2, 45000.00, '2025-06-10'),
(6, 1, 6, 1, 320000.00, '2025-06-12'),
(7, 2, 3, 1, 620000.00, '2025-06-15'),
(8, 3, 2, 3, 25000.00, '2025-06-18'),
(9, 4, 1, 1, 850000.00, '2025-06-20'),
(10, 5, 4, 2, 95000.00, '2025-06-22');

GO

-- ============================================
-- 4. VALIDACION: CONSULTAR LOS REGISTROS
-- ============================================

SELECT * FROM categorias;
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;

-- CONSULTAR CANTIDAD DE REGISTROS POR TABLA

SELECT 'categorias' AS tabla, COUNT(*) AS cantidad FROM categorias
UNION ALL
SELECT 'clientes', COUNT(*) FROM clientes
UNION ALL
SELECT 'productos', COUNT(*) FROM productos
UNION ALL
SELECT 'ventas', COUNT(*) FROM ventas;

GO
