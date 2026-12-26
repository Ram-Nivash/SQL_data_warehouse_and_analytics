/*
==============================
Create Database and Schemas
==============================
*/

USE master;


GO -- this seperate batches when working with multiple SQL Statements.

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1
           FROM   sys.databases
           WHERE  name = 'DataWarehouse')
    BEGIN
        ALTER DATABASE DataWarehouse
            SET SINGLE_USER 
            WITH ROLLBACK IMMEDIATE;
        DROP DATABASE DataWarehouse;
    END


GO
-- Create the 'DataWarehouse' database.
CREATE DATABASE DataWarehouse;


GO
USE DataWarehouse;

-- Create Schemas.
GO
CREATE SCHEMA bronze;


GO
CREATE SCHEMA silver;


GO
CREATE SCHEMA gold;
