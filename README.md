# SistemaPedidosBD

Implementación del modelo de base de datos de un **sistema de pedidos**, desarrollado en **SQL Server** y **SQLite**, con tablas relacionadas, datos de prueba y scripts versionados en GitHub.

## Objetivo

Implementar el modelo de base de datos del sistema de pedidos en SQL Server y SQLite, creando las tablas con sus relaciones, insertando datos de prueba y gestionando el código mediante un repositorio de GitHub.

## Modelo de datos

El sistema está compuesto por 4 tablas:

| Tabla          | Descripción                                              | PK          | FK                                    |
|----------------|-----------------------------------------------------------|-------------|----------------------------------------|
| Cliente        | Datos de los clientes que realizan pedidos                | IdCliente   | —                                       |
| Producto       | Catálogo de productos disponibles                          | IdProducto  | —                                       |
| Pedido         | Cabecera de cada pedido realizado por un cliente           | IdPedido    | IdCliente → Cliente                     |
| DetallePedido  | Líneas de detalle de cada pedido (producto, cantidad, precio) | IdDetalle | IdPedido → Pedido, IdProducto → Producto |

**Relaciones:**
- Un `Cliente` puede tener muchos `Pedido` (1:N).
- Un `Pedido` puede tener muchos `DetallePedido` (1:N).
- Un `Producto` puede aparecer en muchos `DetallePedido` (1:N).

```
Cliente (1) ────< (N) Pedido (1) ────< (N) DetallePedido (N) >──── (1) Producto
```

## Estructura del repositorio

```
SistemaPedidosBD/
│
├── SQLServer/
│   ├── CrearBD.sql      -> Crea la base de datos SistemaPedidos
│   ├── Tablas.sql       -> Crea las tablas, PK y FK
│   ├── Datos.sql        -> Inserta los datos de prueba
│
├── SQLite/
│   ├── CrearBD.sql      -> Instrucciones para crear SistemaPedidos.db
│   ├── Tablas.sql       -> Crea las tablas, PK y FK
│   ├── Datos.sql        -> Inserta los datos de prueba
│   ├── SistemaPedidos.db -> Base de datos ya generada con los datos cargados
│
├── Consultas_Verificacion.sql -> SELECT para verificar los datos
└── README.md
```

## Requisitos previos

- [SQL Server](https://www.microsoft.com/sql-server) (Developer/Express) + [SQL Server Management Studio (SSMS)](https://learn.microsoft.com/sql/ssms/download-sql-server-management-studio-ssms)
- [DB Browser for SQLite](https://sqlitebrowser.org/)
- [Git](https://git-scm.com/) y una cuenta de GitHub

## Cómo ejecutar — SQL Server

1. Abrir SSMS y conectarse a la instancia local.
2. Ejecutar `SQLServer/CrearBD.sql` para crear la base de datos.
3. Ejecutar `SQLServer/Tablas.sql` para crear las tablas con sus PK y FK.
4. Ejecutar `SQLServer/Datos.sql` para insertar los datos de prueba.
5. Ejecutar `Consultas_Verificacion.sql` (usando `+` en vez de `||` para concatenar texto) para comprobar los datos.

## Cómo ejecutar — SQLite

1. Abrir DB Browser for SQLite y crear una nueva base de datos `SistemaPedidos.db` dentro de la carpeta `SQLite/` (o usar la ya incluida).
2. En la pestaña **Ejecutar SQL**, ejecutar `SQLite/Tablas.sql`.
3. Ejecutar `SQLite/Datos.sql`.
4. Ejecutar `Consultas_Verificacion.sql` para comprobar los datos.
5. Guardar los cambios (Escribir cambios).

También puede hacerse por línea de comandos con `sqlite3`:

```bash
sqlite3 SistemaPedidos.db < Tablas.sql
sqlite3 SistemaPedidos.db < Datos.sql
```

## Datos de prueba incluidos

- 5 clientes
- 10 productos
- 5 pedidos
- 10 detalles de pedido

## Cómo subir el proyecto a GitHub

```bash
cd SistemaPedidosBD
git init
git add .
git commit -m "Implementación inicial de SistemaPedidos en SQL Server y SQLite"
git branch -M main
git remote add origin https://github.com/<tu-usuario>/SistemaPedidosBD.git
git push -u origin main
```

## Autora

Xiomara Andrea Villarruel Ramos — Instituto ISMEM, Desarrollo de Sistemas
