/* =========================================================
   Script: CrearBD.sql
   Motor : SQL Server
   Descripción: Crea la base de datos SistemaPedidos
   ========================================================= */

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'SistemaPedidos')
BEGIN
    CREATE DATABASE SistemaPedidos;
END
GO

USE SistemaPedidos;
GO
