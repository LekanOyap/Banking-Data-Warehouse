/*
======================================================================================
DDL Script: Create Bronze Tables
======================================================================================
Script Puropose:
  This script creates tables in the 'bronze' schemas, dropping existing tables if
  they already exist.
Run this script to re-define the DDL structure of 'bronze' tables
=======================================================================================
*/
IF OBJECT_ID ('bronze.accounts','U') IS NOT NULL
    DROP TABLE bronze.accounts
CREATE TABLE bronze.accounts (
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

IF OBJECT_ID ('bronze.atm_transactions','U') IS NOT NULL
    DROP TABLE bronze.atm_transactions
CREATE TABLE bronze.atm_transactions (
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

IF OBJECT_ID ('bronze.branches','U') IS NOT NULL
    DROP TABLE bronze.branches
CREATE TABLE bronze.branches (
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

IF OBJECT_ID ('bronze.credit_cards','U') IS NOT NULL
    DROP TABLE bronze.credit_cards
CREATE TABLE bronze.credit_cards (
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

IF OBJECT_ID ('bronze.customers','U') IS NOT NULL
    DROP TABLE bronze.customers
CREATE TABLE bronze.customers (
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

IF OBJECT_ID ('bronze.employees','U') IS NOT NULL
    DROP TABLE bronze.employees
CREATE TABLE bronze.employees (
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

IF OBJECT_ID ('bronze.fraud_alerts','U') IS NOT NULL
    DROP TABLE bronze.fraud_alerts
CREATE TABLE bronze.fraud_alerts (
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

IF OBJECT_ID ('bronze.kyc_documents','U') IS NOT NULL
    DROP TABLE bronze.kyc_documents
CREATE TABLE bronze.kyc_documents (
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

IF OBJECT_ID ('bronze.loans','U') IS NOT NULL
    DROP TABLE bronze.loans
CREATE TABLE bronze.loans (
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

IF OBJECT_ID ('bronze.transactions','U') IS NOT NULL
    DROP TABLE bronze.transactions
CREATE TABLE bronze.transactions (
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
