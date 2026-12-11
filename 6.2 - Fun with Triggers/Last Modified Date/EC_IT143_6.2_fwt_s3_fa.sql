USE EC_IT143_DA;
GO

-- Step 3: Research and test a solution.

-- Add a column to store the last modification date.
-- Reference:
-- https://learn.microsoft.com/en-us/sql/t-sql/statements/alter-table-transact-sql

IF COL_LENGTH('dbo.t_w3_schools_customers',
              'LastModifiedDate') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedDate DATETIME NULL;
END;
GO

SELECT TOP 10
    CustomerID,
    ContactName,
    LastModifiedDate
FROM dbo.t_w3_schools_customers;