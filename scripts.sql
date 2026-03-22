DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE clientes (
id_cliente INTEGER PRIMARY KEY,
nombre TEXT,
ciudad TEXT,
email TEXT,
telefono TEXT
);

CREATE TABLE productos (
id_producto INTEGER PRIMARY KEY,
nombre_producto TEXT,
precio REAL
);

CREATE TABLE ventas (
id_venta INTEGER PRIMARY KEY,
id_cliente INTEGER,
id_producto INTEGER,
fecha TEXT,
cantidad INTEGER,
FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

INSERT INTO clientes VALUES
(1,'Ana Torres','Santiago','ana@email.com','987654321'),
(2,'Luis Rojas','Valparaiso','luis@email.com','912345678'),
(3,'Carla Diaz','Concepcion','carla@email.com','998877665');

INSERT INTO productos VALUES
(1,'Notebook',800000),
(2,'Mouse',15000),
(3,'Teclado',30000);

INSERT INTO ventas VALUES
(1,1,1,'2024-01-10',1),
(2,2,2,'2024-01-11',2),
(3,1,3,'2024-01-12',1),
(4,3,1,'2024-01-13',1);
SELECT * FROM clientes;
SELECT clientes.nombre, productos.nombre_producto, ventas.fecha
FROM ventas
JOIN clientes ON ventas.id_cliente = clientes.id_cliente
JOIN productos ON ventas.id_producto = productos.id_producto;
SELECT id_cliente, SUM(cantidad) as total_compras
FROM ventas
GROUP BY id_cliente;
SELECT nombre
FROM clientes
WHERE id_cliente IN (
    SELECT id_cliente
    FROM ventas
    GROUP BY id_cliente
    HAVING COUNT(*) > 1
);
ALTER TABLE productos ADD COLUMN stock INTEGER;
UPDATE productos SET stock = 10;
DELETE FROM productos WHERE nombre_producto = 'Mouse';
SELECT * FROM clientes WHERE ciudad = 'Santiago';
SELECT nombre_producto
FROM productos
WHERE id_producto = (
    SELECT id_producto
    FROM ventas
    GROUP BY id_producto
    ORDER BY SUM(cantidad) DESC
    LIMIT 1
);
SELECT nombre
FROM clientes
WHERE id_cliente = (
    SELECT id_cliente
    FROM ventas
    GROUP BY id_cliente
    ORDER BY SUM(cantidad) DESC
    LIMIT 1
);