/*
======================================================
Create Database and Schemas
======================================================
Script Purpose:
	This script creates a new database named 'FitBitProject' after checking if it already exists.
	If the database exists, it is dropped and recreated. Additionnally, the script sets up three schemas
	within the database: 'bronze', 'silver' and 'gold'.

WARNING:
	Running this script will drop the entire 'FitBitProject' database if it exists.
	All data in the database will be permanently deleted. Proceed with caution
	and ensure you have proper backups before running this script.
	*/

USE master;
GO

-- Drop and recreate the 'FitBitProject' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'FitBitProject')
BEGIN
	ALTER DATABASE FitBitProject SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE FitBitProject;
END;
GO

-- Create Databse 'FitBitProject'
CREATE DATABASE FitBitProject;

USE FitBitProject;

-- Create Schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
