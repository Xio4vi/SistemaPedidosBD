/* =========================================================
   Script: Tablas.sql
   Motor : SQL Server
   Descripción: Crea las tablas Cliente, Producto, Pedido
                y DetallePedido con sus PK y FK
   ========================================================= */

USE SistemaPedidos;
GO

-- Eliminar tablas si ya existen (orden inverso por las FK)
IF OBJECT_ID('dbo.DetallePedido', 'U') IS NOT NULL DROP TABLE dbo.DetallePedido;
IF OBJECT_ID('dbo.Pedido', 'U') IS NOT NULL DROP TABLE dbo.Pedido;
IF OBJECT_ID('dbo.Producto', 'U') IS NOT NULL DROP TABLE dbo.Producto;
IF OBJECT_ID('dbo.Cliente', 'U') IS NOT NULL DROP TABLE dbo.Cliente;
GO

-- =========================================================
-- Tabla: Cliente
-- =========================================================
CREATE TABLE dbo.Cliente (
    IdCliente     INT IDENTITY(1,1) NOT NULL,
    Nombres       VARCHAR(80)   NOT NULL,
    Apellidos     VARCHAR(80)   NOT NULL,
    DNI           CHAR(8)       NOT NULL,
    Correo        VARCHAR(100)  NULL,
    Telefono      VARCHAR(20)   NULL,
    Direccion     VARCHAR(150)  NULL,
    FechaRegistro DATETIME      NOT NULL DEFAULT GETDATE(),
    CONSTRAINT PK_Cliente PRIMARY KEY (IdCliente),
    CONSTRAINT UQ_Cliente_DNI UNIQUE (DNI)
);
GO

-- =========================================================
-- Tabla: Producto
-- =========================================================
CREATE TABLE dbo.Producto (
    IdProducto    INT IDENTITY(1,1) NOT NULL,
    Nombre        VARCHAR(100)  NOT NULL,
    Descripcion   VARCHAR(250)  NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,
    Stock         INT           NOT NULL DEFAULT 0,
    CONSTRAINT PK_Producto PRIMARY KEY (IdProducto),
    CONSTRAINT CK_Producto_Precio CHECK (PrecioUnitario >= 0),
    CONSTRAINT CK_Producto_Stock CHECK (Stock >= 0)
);
GO

-- =========================================================
-- Tabla: Pedido
-- =========================================================
CREATE TABLE dbo.Pedido (
    IdPedido    INT IDENTITY(1,1) NOT NULL,
    IdCliente   INT           NOT NULL,
    FechaPedido DATETIME      NOT NULL DEFAULT GETDATE(),
    Estado      VARCHAR(20)   NOT NULL DEFAULT 'Pendiente',
    CONSTRAINT PK_Pedido PRIMARY KEY (IdPedido),
    CONSTRAINT FK_Pedido_Cliente FOREIGN KEY (IdCliente)
        REFERENCES dbo.Cliente (IdCliente)
);
GO

-- =========================================================
-- Tabla: DetallePedido
-- =========================================================
CREATE TABLE dbo.DetallePedido (
    IdDetalle     INT IDENTITY(1,1) NOT NULL,
    IdPedido      INT           NOT NULL,
    IdProducto    INT           NOT NULL,
    Cantidad      INT           NOT NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,
    Subtotal      AS (Cantidad * PrecioUnitario) PERSISTED,
    CONSTRAINT PK_DetallePedido PRIMARY KEY (IdDetalle),
    CONSTRAINT FK_Detalle_Pedido FOREIGN KEY (IdPedido)
        REFERENCES dbo.Pedido (IdPedido),
    CONSTRAINT FK_Detalle_Producto FOREIGN KEY (IdProducto)
        REFERENCES dbo.Producto (IdProducto),
    CONSTRAINT CK_Detalle_Cantidad CHECK (Cantidad > 0)
);
GO
