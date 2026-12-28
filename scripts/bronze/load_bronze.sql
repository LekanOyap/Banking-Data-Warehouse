/*
===================================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===================================================================================
Script Purpose:
  This stored procedure loads data into the 'bronze' schema from external csv files.
  It performs the following actions:
   - It truncates the 'bronze' tables before loading data.
   - Uses the 'BULK INSERT' command to load data from csv files to bronze tables.

Parameters:
  None
This stored procedure does not accept any parameters or return any values.

Usage Example:
  EXEC bronze.load_bronze;
===================================================================================
*/
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'bronze')
BEGIN
    EXEC('CREATE SCHEMA bronze');
END
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    TRUNCATE TABLE bronze.accounts;

    BULK INSERT bronze.accounts
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\accounts.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.atm_transactions;

    BULK INSERT bronze.atm_transactions
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\atm_transactions.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.branches;

    BULK INSERT bronze.branches
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\branches.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.branches;
    BULK INSERT bronze.branches
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\branches.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.credit_cards;
    BULK INSERT bronze.credit_cards
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\credit_cards.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.customers;
    BULK INSERT bronze.customers
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\customers.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.employees;
    BULK INSERT bronze.employees
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\employees.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.fraud_alerts;
    BULK INSERT bronze.fraud_alerts
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\fraud_alerts.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.kyc_documents;
    BULK INSERT bronze.kyc_documents
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\kyc_documents.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.loans;
    BULK INSERT bronze.loans
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\loans.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

    TRUNCATE TABLE bronze.transactions;
    BULK INSERT bronze.transactions
    FROM 'C:\Users\Olalekan\Downloads\Dataset-20260920T214206Z-1-001\Dataset\transactions.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );
    GO

END;
