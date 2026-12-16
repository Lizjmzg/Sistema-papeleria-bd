CREATE DATABASE sistema_papeleria;
USE sistema_papeleria;

-- TABLA CATEGORIAS

CREATE TABLE categoria(
id_categoria INT AUTO_INCREMENT,
nombre VARCHAR(35) NOT NULL,
descripcion VARCHAR(100),
PRIMARY KEY( id_categoria)
);

-- TABLA PRODUCTO, NOMBRE DEL PRODUCTO Y PRIMER IDENTIFICACION

CREATE TABLE producto(
id_producto INT AUTO_INCREMENT,
id_categoria INT,
nombre VARCHAR(35) NOT NULL,
PRIMARY KEY (id_producto),
FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)

);

-- TABLA PRODUCTO FISICO 

CREATE TABLE producto_fisico(
id_producto_fisico INT AUTO_INCREMENT,
id_producto INT ,
marca VARCHAR(100) ,
stock_min INT,
stock_total INT,
estado VARCHAR (20),
tipo_producto VARCHAR(50),
PRIMARY KEY (id_producto_fisico),
FOREIGN KEY  (id_producto) REFERENCES producto(id_producto) 
);

-- TABLA SERVICIO

CREATE TABLE servicio (
id_servicio INT AUTO_INCREMENT,
id_producto INT,
copias INT,
impresiones INT,
PRIMARY KEY (id_servicio),
FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

-- TABLA CLIENTE

CREATE TABLE cliente(
id_cliente INT AUTO_INCREMENT,
nombre VARCHAR (50) NOT NULL,
apellido_paterno VARCHAR (50),
telefono VARCHAR(20),
PRIMARY KEY (id_cliente)
);

-- TABLA EMPLEADO

CREATE TABLE empleado(
id_empleado INT AUTO_INCREMENT,
nombre VARCHAR (100) NOT NULL,
apellido_paterno VARCHAR (50),
apellido_materno VARCHAR (50),
cargo VARCHAR(50),
PRIMARY KEY (id_empleado)
);

-- TABLA PROVEEDOR

CREATE TABLE proveedor(
id_proveedor INT AUTO_INCREMENT ,
nombre_empresa VARCHAR (100),
nombre VARCHAR(100) NOT NULL,
apellido_paterno VARCHAR (50),
telefono VARCHAR (20),
correo VARCHAR (100),
PRIMARY KEY (id_proveedor)
);

-- TABLA VENTA

CREATE TABLE venta(
id_venta INT AUTO_INCREMENT,
id_cliente INT,
id_empleado INT,
fecha DATE,
hora TIME,
forma_de_pago VARCHAR (50),
total_venta DECIMAL(10,2),
descuento_total DECIMAL(10,2),
PRIMARY KEY (id_venta),
FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
);

-- TABLA DETALLE DE VENTA

CREATE TABLE detalle_venta (
id_detalle_venta INT AUTO_INCREMENT,
id_venta INT,
id_producto INT,
cantidad_producto INT,
precio_unitario DECIMAL(10,2),
descuento_prod DECIMAL(10,2),
PRIMARY KEY (id_detalle_venta),
FOREIGN KEY (id_venta) REFERENCES venta(id_venta),
FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

-- TABLA COMPRA

CREATE TABLE compra(
id_compra INT AUTO_INCREMENT,
id_proveedor INT,
fecha DATE, 
hora TIME,
PRIMARY KEY (id_compra),
FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor)
);

-- TABLA DETALLE DE COMPRA

CREATE TABLE detalle_compra(
id_detalle_compra INT AUTO_INCREMENT,
id_compra INT,
id_producto INT,
cantidad INT,
costo_unitario DECIMAL (10,2),
PRIMARY KEY (id_detalle_compra),
FOREIGN KEY (id_compra) REFERENCES compra(id_compra),
FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

-- TABLA APARTADO

CREATE TABLE apartado (
id_apartado INT AUTO_INCREMENT,
id_cliente INT,
fecha DATE,
tipo_anticipo DECIMAL(10,2),
estatus VARCHAR(30),   -- secambia status a estatus ya que es palabra reservada
PRIMARY KEY (id_apartado),
FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

-- TABLA DETALLE DE APARTADO

CREATE TABLE detalle_apartado(
id_detalle_apartado INT AUTO_INCREMENT,
id_apartado INT,
id_producto INT,
cantidad INT,
PRIMARY KEY (id_detalle_apartado),
FOREIGN KEY (id_apartado) REFERENCES apartado(id_apartado),
FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

-- TABLA MOVIMIENTOS DE INVENTARIO 

CREATE TABLE movimiento_inventario(
id_movimiento INT AUTO_INCREMENT,
id_producto INT,
id_empleado INT,
tipo VARCHAR (50),
fecha DATE,
hora TIME,
cantidad INT,
PRIMARY KEY (id_movimiento),
FOREIGN KEY (id_producto) REFERENCES producto(id_producto),
FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
);
