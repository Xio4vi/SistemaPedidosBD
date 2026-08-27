/* =========================================================
   Script: Consultas_Verificacion.sql
   Descripción: Consultas SELECT para verificar que los datos
                se hayan almacenado correctamente.
                Compatible con SQL Server y SQLite.
   ========================================================= */

SELECT * FROM Cliente;

SELECT * FROM Producto;

SELECT * FROM Pedido;

SELECT * FROM DetallePedido;

-- Consulta adicional: detalle de pedidos con nombre de cliente
-- y producto, y el total por pedido.
SELECT
    p.IdPedido,
    c.Nombres || ' ' || c.Apellidos AS Cliente,
    pr.Nombre                        AS Producto,
    d.Cantidad,
    d.PrecioUnitario,
    d.Subtotal
FROM DetallePedido d
JOIN Pedido   p  ON p.IdPedido   = d.IdPedido
JOIN Cliente  c  ON c.IdCliente  = p.IdCliente
JOIN Producto pr ON pr.IdProducto = d.IdProducto
ORDER BY p.IdPedido;

-- Nota: en SQL Server, reemplazar el operador de concatenación
-- '||' por '+' -> c.Nombres + ' ' + c.Apellidos
