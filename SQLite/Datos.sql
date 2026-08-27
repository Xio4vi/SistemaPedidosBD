/* =========================================================
   Script: Datos.sql
   Motor : SQLite
   Descripción: Inserta datos de prueba en Cliente, Producto,
                Pedido y DetallePedido
   ========================================================= */

PRAGMA foreign_keys = ON;

-- =========================================================
-- Clientes (5)
-- =========================================================
INSERT INTO Cliente (Nombres, Apellidos, DNI, Correo, Telefono, Direccion) VALUES
('Xiomara Andrea', 'Villarruel Ramos', '71234567', 'xiomara.villarruel@correo.com', '987654321', 'Av. Los Álamos 123, Lima'),
('Carlos Andrés',  'Ramírez Solís',    '72345678', 'carlos.ramirez@correo.com',    '987654322', 'Jr. Las Flores 456, Lima'),
('María Fernanda', 'Torres Quispe',    '73456789', 'maria.torres@correo.com',      '987654323', 'Calle Los Pinos 789, Lima'),
('Jorge Luis',     'Mendoza Paredes',  '74567890', 'jorge.mendoza@correo.com',     '987654324', 'Av. Grau 321, Lima'),
('Lucía Isabel',   'Chávez Rojas',     '75678901', 'lucia.chavez@correo.com',      '987654325', 'Jr. Ayacucho 654, Lima');

-- =========================================================
-- Productos (10)
-- =========================================================
INSERT INTO Producto (Nombre, Descripcion, PrecioUnitario, Stock) VALUES
('Laptop Lenovo IdeaPad 3',    'Laptop 15.6" Ryzen 5, 8GB RAM, 512GB SSD', 2199.90, 15),
('Mouse Inalámbrico Logitech', 'Mouse óptico inalámbrico M170',            39.90,   50),
('Teclado Mecánico Redragon',  'Teclado mecánico RGB switch rojo',         129.90,  30),
('Monitor Samsung 24"',        'Monitor LED Full HD 24 pulgadas',          599.90,  20),
('Disco SSD Kingston 480GB',   'Unidad de estado sólido SATA III',         149.90,  40),
('Impresora Epson L3250',      'Impresora multifuncional tinta continua',  699.90,  10),
('Audífonos HyperX Cloud',     'Audífonos gamer con micrófono',            249.90,  25),
('Webcam Logitech C920',       'Cámara web Full HD 1080p',                 259.90,  18),
('Silla Gamer Havit',          'Silla ergonómica reclinable',               699.90,  8),
('USB Kingston 64GB',          'Memoria USB 3.0 64GB',                      39.90,  60);

-- =========================================================
-- Pedidos (5)
-- =========================================================
INSERT INTO Pedido (IdCliente, FechaPedido, Estado) VALUES
(1, '2026-08-01', 'Entregado'),
(2, '2026-08-05', 'Entregado'),
(3, '2026-08-10', 'En proceso'),
(4, '2026-08-15', 'Pendiente'),
(5, '2026-08-20', 'Pendiente');

-- =========================================================
-- Detalle de Pedido (10)
-- =========================================================
INSERT INTO DetallePedido (IdPedido, IdProducto, Cantidad, PrecioUnitario) VALUES
(1, 1, 1, 2199.90),
(1, 2, 2, 39.90),
(2, 4, 1, 599.90),
(2, 5, 1, 149.90),
(3, 3, 1, 129.90),
(3, 7, 1, 249.90),
(4, 6, 1, 699.90),
(4, 10, 3, 39.90),
(5, 8, 1, 259.90),
(5, 9, 1, 699.90);
