/* =========================================================
   Script: CrearBD.sql
   Motor : SQLite
   Descripción: Instrucciones para crear la base de datos
                SistemaPedidos.db

   SQLite no usa CREATE DATABASE: el archivo .db se crea
   automáticamente al conectarse a él por primera vez.

   Opción A - Desde la terminal (sqlite3):
       sqlite3 SistemaPedidos.db

   Opción B - Desde DB Browser for SQLite:
       Archivo > Nueva Base de Datos... > SistemaPedidos.db

   Luego ejecutar Tablas.sql y Datos.sql sobre ese archivo.
   ========================================================= */

-- Habilitar el uso de claves foráneas (SQLite las trae
-- desactivadas por defecto; debe activarse en cada conexión)
PRAGMA foreign_keys = ON;
