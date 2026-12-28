/* 

==========================================================================

Create Database and Schemas 

==========================================================================

Script Purpose : 
    This script creates a new database name 'DataWarehouse' after checking if it already exists. 
    If the database exists, it is dropped and recreated. Additionally, the scipt sets up three schemas within the database : 'bronze', 'silver', 'gold'.

WARNING : 
  Running this script will drop the entire 'DataWarehouse' database if it exists. 
  All data in the database will be permanently deleted. Proceed with causin and ensure you have proper backups before running this script.

*/

USE MASTER; 
GO 

-- Drop and recreate the 'DataWarehouse' database 
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN 
  ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWarehouse;
END;
GO 

-- Create the 'DataWarehouse' database 
CREATE DATABASE 'DataWarehouse';
GO

USE DataWarehouse;
GO 

--- Create SCHEMAS 

CREATE SCHEMA Bronze;
GO 

CREATE SCHEMA Silver;
GO 

CREATE SCHEMA Gold;
GO 



