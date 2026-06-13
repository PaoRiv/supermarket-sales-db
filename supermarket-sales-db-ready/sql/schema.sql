CREATE DATABASE IF NOT EXISTS supermarket_sales_db;
USE supermarket_sales_db;

DROP TABLE IF EXISTS detalle_factura;
DROP TABLE IF EXISTS factura;
DROP TABLE IF EXISTS tiempo_venta;
DROP TABLE IF EXISTS producto;
DROP TABLE IF EXISTS categoria_producto;
DROP TABLE IF EXISTS cliente_miembro;
DROP TABLE IF EXISTS cliente_normal;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS metodo_pago;
DROP TABLE IF EXISTS sucursal;

CREATE TABLE sucursal (
    id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
    codigo_sucursal VARCHAR(10) NOT NULL UNIQUE,
    nombre_sucursal VARCHAR(50) NOT NULL,
    ciudad VARCHAR(50) NOT NULL
);

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    genero ENUM('Male', 'Female') NOT NULL
);

CREATE TABLE cliente_miembro (
    id_cliente INT PRIMARY KEY,
    puntos_acumulados INT DEFAULT 0 CHECK (puntos_acumulados >= 0),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE cliente_normal (
    id_cliente INT PRIMARY KEY,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE categoria_producto (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
);

CREATE TABLE producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL CHECK (precio_unitario > 0),
    FOREIGN KEY (id_categoria) REFERENCES categoria_producto(id_categoria)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE metodo_pago (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    nombre_pago ENUM('Cash', 'Credit card', 'Ewallet') NOT NULL UNIQUE
);

CREATE TABLE tiempo_venta (
    id_tiempo INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    dia INT NOT NULL CHECK (dia BETWEEN 1 AND 31),
    mes INT NOT NULL CHECK (mes BETWEEN 1 AND 12),
    anio INT NOT NULL,
    parte_dia VARCHAR(20) NOT NULL
);

CREATE TABLE factura (
    id_factura VARCHAR(20) PRIMARY KEY,
    id_sucursal INT NOT NULL,
    id_cliente INT NOT NULL,
    id_pago INT NOT NULL,
    id_tiempo INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL CHECK (subtotal >= 0),
    impuesto DECIMAL(10,2) NOT NULL CHECK (impuesto >= 0),
    total DECIMAL(10,2) NOT NULL CHECK (total >= 0),
    cogs DECIMAL(10,2) NOT NULL CHECK (cogs >= 0),
    gross_income DECIMAL(10,2) NOT NULL CHECK (gross_income >= 0),
    rating DECIMAL(3,1) NOT NULL CHECK (rating BETWEEN 1 AND 10),
    FOREIGN KEY (id_sucursal) REFERENCES sucursal(id_sucursal)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (id_pago) REFERENCES metodo_pago(id_pago)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (id_tiempo) REFERENCES tiempo_venta(id_tiempo)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE detalle_factura (
    id_factura VARCHAR(20),
    id_producto INT,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL CHECK (precio_unitario > 0),
    subtotal_linea DECIMAL(10,2) NOT NULL CHECK (subtotal_linea >= 0),
    impuesto_linea DECIMAL(10,2) NOT NULL CHECK (impuesto_linea >= 0),
    total_linea DECIMAL(10,2) NOT NULL CHECK (total_linea >= 0),
    PRIMARY KEY (id_factura, id_producto),
    FOREIGN KEY (id_factura) REFERENCES factura(id_factura)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
