/* =========================================================
   Script: Tablas.sql
   Motor : SQLite
   Descripción: Crea las tablas Cliente, Producto, Pedido
                y DetallePedido con sus PK y FK
   ========================================================= */

PRAGMA foreign_keys = ON;

-- Eliminar tablas si ya existen (orden inverso por las FK)
DROP TABLE IF EXISTS DetallePedido;
DROP TABLE IF EXISTS Pedido;
DROP TABLE IF EXISTS Producto;
DROP TABLE IF EXISTS Cliente;

-- =========================================================
-- Tabla: Cliente
-- =========================================================
CREATE TABLE Cliente (
    IdCliente     INTEGER PRIMARY KEY AUTOINCREMENT,
    Nombres       TEXT    NOT NULL,
    Apellidos     TEXT    NOT NULL,
    DNI           TEXT    NOT NULL UNIQUE,
    Correo        TEXT,
    Telefono      TEXT,
    Direccion     TEXT,
    FechaRegistro TEXT    NOT NULL DEFAULT (datetime('now'))
);

-- =========================================================
-- Tabla: Producto
-- =========================================================
CREATE TABLE Producto (
    IdProducto     INTEGER PRIMARY KEY AUTOINCREMENT,
    Nombre         TEXT    NOT NULL,
    Descripcion    TEXT,
    PrecioUnitario REAL    NOT NULL CHECK (PrecioUnitario >= 0),
    Stock          INTEGER NOT NULL DEFAULT 0 CHECK (Stock >= 0)
);

-- =========================================================
-- Tabla: Pedido
-- =========================================================
CREATE TABLE Pedido (
    IdPedido    INTEGER PRIMARY KEY AUTOINCREMENT,
    IdCliente   INTEGER NOT NULL,
    FechaPedido TEXT    NOT NULL DEFAULT (datetime('now')),
    Estado      TEXT    NOT NULL DEFAULT 'Pendiente',
    FOREIGN KEY (IdCliente) REFERENCES Cliente (IdCliente)
);

-- =========================================================
-- Tabla: DetallePedido
-- =========================================================
CREATE TABLE DetallePedido (
    IdDetalle      INTEGER PRIMARY KEY AUTOINCREMENT,
    IdPedido       INTEGER NOT NULL,
    IdProducto     INTEGER NOT NULL,
    Cantidad       INTEGER NOT NULL CHECK (Cantidad > 0),
    PrecioUnitario REAL    NOT NULL,
    Subtotal       REAL    GENERATED ALWAYS AS (Cantidad * PrecioUnitario) STORED,
    FOREIGN KEY (IdPedido)   REFERENCES Pedido (IdPedido),
    FOREIGN KEY (IdProducto) REFERENCES Producto (IdProducto)
);
