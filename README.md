# Sistema de Papelería

Proyecto de la materia de Bases de Datos (FES Acatlán, UNAM). Base de datos en MySQL para administrar una papelería: productos, ventas, compras a proveedores, apartados e inventario.

## ¿Qué hace?

Permite llevar el control de:

- **Productos y categorías**: los artículos que se venden, organizados por tipo (cuadernos, plumas, mochilas, etc.). Un producto puede ser un **producto físico** (con marca y stock) o un **servicio** (copias e impresiones).
- **Ventas**: quién compró, qué empleado atendió, qué productos se llevó, la forma de pago y los descuentos.
- **Compras**: los pedidos que se le hacen a cada proveedor y el costo de cada producto.
- **Apartados**: productos que un cliente aparta dejando un anticipo.
- **Inventario**: los movimientos de entrada y salida de productos, registrados por empleado.

## Estructura de la base de datos

Contiene 14 tablas: `categoria`, `producto`, `producto_fisico`, `servicio`, `cliente`, `empleado`, `proveedor`, `venta`, `detalle_venta`, `compra`, `detalle_compra`, `apartado`, `detalle_apartado` y `movimiento_inventario`.

## Archivos del proyecto

| Archivo | Contenido |
|---|---|
| `D-ER.png` | Diagrama Entidad-Relación |
| `D-R.pdf` | Diagrama Relacional |
| `DDL_CreacionObjetos.sql` | Creación de la base de datos y las tablas |
| `DML_AlimentacionDatos.sql` | Inserción de datos de ejemplo |
| `DQL_SolucionProblemas.sql` | Consultas que resuelven distintos problemas |

## Consultas incluidas

El archivo DQL tiene 28 consultas organizadas por tema:

- `SELECT` y `FROM` básicos (5)
- `WHERE` con operadores aritméticos y lógicos (5)
- `ORDER BY` (5)
- `GROUP BY` y `HAVING` (5)
- Subconsultas (3)
- `JOIN` con INNER, LEFT y RIGHT (5)

## Cómo usarlo

Ejecuta los archivos en este orden:

1. `DDL_CreacionObjetos.sql`
2. `DML_AlimentacionDatos.sql`
3. `DQL_SolucionProblemas.sql`
