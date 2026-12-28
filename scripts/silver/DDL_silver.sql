DDL Script: Create Silver Tables
======================================================================================
Script Puropose:
  This script creates tables in the 'silver' schemas, dropping existing tables if
  they already exist.
Run this script to re-define the DDL structure of 'silver' tables
=======================================================================================
*/
IF OBJECT_ID ('silver.accounts','U') IS NOT NULL
    DROP TABLE silver.accounts
CREATE TABLE silver.accounts (
    account_id NVARCHAR(255),
    customer_id NVARCHAR(255),
    amount NVARCHAR(255),
    status NVARCHAR(255),
    type NVARCHAR(255),
    date DATE,
    branch NVARCHAR(255),
    remarks NVARCHAR(255),
    flag NVARCHAR(50)
);
GO

IF OBJECT_ID ('silver.atm_transactions','U') IS NOT NULL
    DROP TABLE silver.atm_transactions
CREATE TABLE silver.atm_transactions (
    atm_txn_id NVARCHAR(255),
    customer_id NVARCHAR(255),
    account_id NVARCHAR(255),
    amount NVARCHAR(255),
    status NVARCHAR(255),
    type NVARCHAR(255),
    date DATE,
    branch NVARCHAR(255),
    remarks NVARCHAR(255),
    flag NVARCHAR(50)

);
GO

IF OBJECT_ID ('silver.branches','U') IS NOT NULL
    DROP TABLE silver.branches
CREATE TABLE silver.branches (
    branch_id NVARCHAR(255),
    customer_id NVARCHAR(255),
    account_id NVARCHAR(255),
    amount NVARCHAR(255),
    status NVARCHAR(255),
    type NVARCHAR(255),
    date DATE,
    branch NVARCHAR(255) ,
    remarks NVARCHAR(255),
    flag NVARCHAR(50)
);
GO

IF OBJECT_ID ('silver.credit_cards','U') IS NOT NULL
    DROP TABLE silver.credit_cards
CREATE TABLE silver.credit_cards (
    card_id NVARCHAR(255),
    customer_id NVARCHAR(255),
    account_id NVARCHAR(255),
    amount NVARCHAR(255),
    status NVARCHAR(255),
    type NVARCHAR(255),
    date DATE,
    branch NVARCHAR(50),
    remarks NVARCHAR(50),
    flag NVARCHAR(50)
);
GO 

IF OBJECT_ID ('silver.customers','U') IS NOT NULL
    DROP TABLE silver.customers
CREATE TABLE silver.customers (
    customer_id NVARCHAR(255),
    name NVARCHAR(255),
    gender NVARCHAR(255),
    dob DATE,
    phone NVARCHAR(255),
    email NVARCHAR(255),
    city NVARCHAR(255),
    state NVARCHAR(255),
    kyc_status NVARCHAR(255),
    created_date DATE
);
GO

IF OBJECT_ID ('silver.employees','U') IS NOT NULL
    DROP TABLE silver.employees
CREATE TABLE silver.employees (
    employee_id NVARCHAR(255),
    customer_id NVARCHAR(255),
    account_id NVARCHAR(255),
    amount NVARCHAR(255),
    status NVARCHAR(255),
    type NVARCHAR(255),
    date DATE,
    branch NVARCHAR(255),
    remarks NVARCHAR(255),
    flag NVARCHAR(50)
);
GO

IF OBJECT_ID ('silver.fraud_alerts','U') IS NOT NULL
    DROP TABLE silver.fraud_alerts
CREATE TABLE silver.fraud_alerts (
    alert_id NVARCHAR(255),
    customer_id NVARCHAR(255),
    account_id NVARCHAR(255),
    amount NVARCHAR(255),
    status NVARCHAR(50),
    type NVARCHAR(50),
    date DATE,
    branch NVARCHAR(50),
    remarks NVARCHAR(50),
    flag NVARCHAR(50)
);
GO

IF OBJECT_ID ('silver.kyc_documents','U') IS NOT NULL
    DROP TABLE silver.kyc_documents
CREATE TABLE silver.kyc_documents (
    document_id NVARCHAR(255),
    customer_id NVARCHAR(255),
    account_id NVARCHAR(255),
    amount NVARCHAR(255),
    status NVARCHAR(255),
    type NVARCHAR(255),
    date DATE,
    branch NVARCHAR(255),
    remarks NVARCHAR(50),
    flag NVARCHAR(50)
);
GO

IF OBJECT_ID ('silver.loans','U') IS NOT NULL
    DROP TABLE silver.loans
CREATE TABLE silver.loans (
    loan_id NVARCHAR(50),
    customer_id NVARCHAR(50),
    account_id NVARCHAR(50),
    amount NVARCHAR(255),
    status NVARCHAR(50),
    type NVARCHAR(50),
    date DATE,
    branch NVARCHAR(50),
    remarks NVARCHAR(50),
    flag NVARCHAR(50)
);
GO

IF OBJECT_ID ('silver.transactions','U') IS NOT NULL
    DROP TABLE silver.transactions
CREATE TABLE silver.transactions (
    transactions_id NVARCHAR(255),
    customer_id NVARCHAR(255),
    account_id NVARCHAR(255),
    amount NVARCHAR(255),
    status NVARCHAR(255),
    type NVARCHAR(255),
    date DATE,
    branch NVARCHAR(255),
    remarks NVARCHAR(255),
    flag NVARCHAR(50)
);
