-- Problemas con SELECT y FROM solamente (5)

-- 1. Mostrar todos los clientes registrados
SELECT * FROM cliente;

-- 2. Mostrar todos los productos disponibles
SELECT * FROM producto;

-- 3. Mostrar nombre, apellido_paterno y teléfono de los clientes

SELECT nombre, apellido_paterno, telefono FROM cliente;

-- 4. Mostrar nombre, apellido_paterno, apellido_materno y cargo de los empleados

SELECT nombre, apellido_paterno, apellido_materno, cargo FROM empleado;

-- 5. Mostrar nombre_empresa, nombre, apellido_paterno y correo de los proveedores

SELECT nombre_empresa, nombre, apellido_paterno, correo FROM proveedor;

-- Problemas que incluyan WHERE con operadores aritméticos y lógicos (5)

-- 1. Productos con stock menor a 20 unidades
SELECT * FROM producto_fisico
WHERE stock_total < 20;

-- 2. Productos cuyo stock sea mayor al stock mínimo
SELECT * FROM producto_fisico
WHERE stock_total > stock_min;

-- 3. Mostrar los apartados pendientes cuyo anticipo sea mayor a $100.
SELECT * FROM apartado
WHERE tipo_anticipo > 100
AND estatus = 'Pendiente';

-- 4. Mostrar los empleados que ocupan el puesto de Cajero o Administrador.

SELECT * FROM empleado
WHERE cargo = 'Cajero'
OR cargo = 'Administrador';

-- 5. Mostrar las ventas cuyo importe total se encuentre entre $300 y $1000.

SELECT * FROM venta
WHERE total_venta BETWEEN 300 AND 1000;

-- Problemas que incluyan ORDER BY (5)

-- 1. Clientes ordenados por apellido_paterno
SELECT * FROM cliente
ORDER BY apellido_paterno ASC;

-- 2. Productos ordenados alfabéticamente
SELECT * FROM producto
ORDER BY nombre ASC;

-- 3. Ventas de mayor a menor importe
SELECT * FROM venta
ORDER BY total_venta DESC;

-- 4. Compras más recientes primero
SELECT * FROM compra
ORDER BY fecha DESC;

-- 5. Productos físicos con mayor stock
SELECT * FROM producto_fisico
ORDER BY stock_total DESC;

-- Problemas que incluyan GROUP BY y HAVING (5)

-- 1. Cantidad de ventas realizadas por cada cliente
SELECT id_cliente, COUNT(*) AS total_ventas
FROM venta
GROUP BY id_cliente;

-- 2. Clientes con más de una venta
SELECT id_cliente, COUNT(*) AS total_ventas
FROM venta
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- 3. Total vendido por empleado
SELECT id_empleado, SUM(total_venta) AS total_vendido
FROM venta
GROUP BY id_empleado;

-- 4. Productos vendidos más de 5 veces
SELECT id_producto, SUM(cantidad_producto) AS total_vendido
FROM detalle_venta
GROUP BY id_producto
HAVING SUM(cantidad_producto) > 5;

-- 5. Proveedores con más de una compra registrada
SELECT id_proveedor, COUNT(*) AS total_compras
FROM compra
GROUP BY id_proveedor
HAVING COUNT(*) > 1;

-- Problemas con Subconsultas (3)

-- 1. Venta con el importe más alto
SELECT * FROM venta
WHERE total_venta =
( SELECT MAX(total_venta) FROM venta
);

-- 2. Producto con el stock más alto
SELECT * FROM producto_fisico
WHERE stock_total =
( SELECT MAX(stock_total) FROM producto_fisico
);

-- 3. Cliente que realizó la venta más reciente
SELECT * FROM cliente
WHERE id_cliente =
( SELECT id_cliente FROM venta 
ORDER BY fecha DESC
LIMIT 1
);

-- Problemas que incluyan JOIN (5)

-- 1. Mostrar nombre del cliente y sus ventas
SELECT c.nombre, c.apellido_paterno, v.id_venta, v.total_venta
FROM cliente c
INNER JOIN venta v
ON c.id_cliente = v.id_cliente;

-- 2. Mostrar empleado que realizó cada venta
SELECT e.nombre, e.cargo, v.id_venta, v.total_venta
FROM empleado e
INNER JOIN venta v
ON e.id_empleado = v.id_empleado;

-- 3. Mostrar todos los productos y, en caso de existir, la información de su categoría.
SELECT p.id_producto, p.nombre AS producto, c.nombre AS categoria
FROM producto p
LEFT JOIN categoria c
ON p.id_categoria = c.id_categoria;

-- 4. Mostrar todas las categorías y los productos que pertenecen a ellas.
SELECT c.id_categoria, c.nombre AS categoria, p.nombre AS producto
FROM producto p
RIGHT JOIN categoria c
ON p.id_categoria = c.id_categoria;

-- 5. Mostrar el número de venta, el cliente que realizó la compra, 
-- el empleado que la atendió, el producto vendido y la cantidad vendida.

SELECT v.id_venta, c.nombre AS cliente, c.apellido_paterno, e.nombre AS empleado, e.cargo, p.nombre AS producto,
dv.cantidad_producto, dv.precio_unitario FROM venta v
INNER JOIN cliente c
ON v.id_cliente = c.id_cliente
INNER JOIN empleado e
ON v.id_empleado = e.id_empleado
INNER JOIN detalle_venta dv
ON v.id_venta = dv.id_venta
INNER JOIN producto p
ON dv.id_producto = p.id_producto;
