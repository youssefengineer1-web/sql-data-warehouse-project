/*
===============================================================================
  Data Warehouse Initialization
===============================================================================
  Purpose:
    Create a clean DataWareHouse environment for development and testing.

  Warning:
    This script recreates the database and permanently removes existing data.
===============================================================================
*/

USE master;
GO

/* Remove the existing warehouse database before recreating it. */
IF EXISTS (
    SELECT 1
    FROM sys.databases
    WHERE name = 'DataWareHouse'
)
BEGIN
    ALTER DATABASE DataWareHouse
        SET SINGLE_USER
        WITH ROLLBACK IMMEDIATE;

    DROP DATABASE DataWareHouse;
END;

/* ------------------------------------------------
   Database
   ------------------------------------------------ */
CREATE DATABASE DataWareHouse;
GO

USE DataWareHouse;
GO

/* ------------------------------------------------
   Warehouse Layers

   bronze - Raw source data
   silver - Cleansed and standardized data
   gold   - Analytics-ready facts and dimensions
   ------------------------------------------------ */
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
