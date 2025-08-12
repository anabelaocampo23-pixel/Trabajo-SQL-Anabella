CREATE DATABASE cafeteria_don_espacio;
USE cafeteria_don_espacio;

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefono VARCHAR(20)
);

CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    categoria VARCHAR(50)
);

CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE NOT NULL,
    id_cliente INT,
    total DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

CREATE TABLE Detalle_Ventas (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_venta INT,
    id_producto INT,
    cantidad INT NOT NULL,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (id_venta) REFERENCES Ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

INSERT INTO Clientes (nombre, email, telefono) VALUES
('Juan Pérez', 'juan@gmail.com', '111-282-383'),
('Pablo Paez', 'ppaez@gmail.com', '123-212-355'),
('Martina Cuenca', 'martinacuenca1@gmail.com', '111-262-663'),
('Victor Mendez', 'mendezv@gmail.com', '111-452-893'),
('Ana Gómez', 'ana@gmail.com', '222-232-434');

INSERT INTO Productos (nombre, precio, stock, categoria) VALUES
('Café Latte', 1500.00, 20, 'Café'),
('Capuchino', 1600.00, 15, 'Café'),
('Matcha latte', 1800.00, 15, 'Café'),
('Capuchino', 1600.00, 15, 'Café'),
('Brownie', 1200.00, 10, 'Postre');

INSERT INTO Ventas (fecha, id_cliente, total) VALUES
('2025-08-10', 1, 4300.00);

INSERT INTO Detalle_Ventas (id_venta, id_producto, cantidad, subtotal) VALUES
(1, 1, 2, 3000.00),
(1, 3, 1, 1200.00);
