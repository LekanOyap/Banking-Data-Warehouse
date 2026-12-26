/*
============================================
Create Database and Schemas
============================================
Script Purpose:
    This script creates a new database named 'BankingDB' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the scripts sets up three 
    schemas within the database:'bronze','silver' and 'gold'

WARNING:
    Running this script would drop the entire 'BankingDB' after checking if it already
    exists.All the data in the database would be permanently deleted. Proceed with caution and ensure
    you have proper backups before running this script.
*/

USE master;
GO

  ----Drop and recreate 'BankingDB' database
IF EXISTS(SELECT 1 FROM sys.databases WHERE name='BankingDB')
BEGIN
  ALTER DATABASE BankingDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE BankingDB;
END;

----Create the 'BankingDB' Database----
CREATE DATABASE BankingDB;
GO
  
Use BankingDB;
GO
  
CREATE SCHEMA bronze;
GO
  
CREATE SCHEMA silver;
GO
  
CREATE SCHEMA gold;
GO
