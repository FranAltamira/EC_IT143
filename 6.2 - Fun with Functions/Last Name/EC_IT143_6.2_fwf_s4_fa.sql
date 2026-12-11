USE EC_IT143_DA;
GO

-- Step 4: Research and test a solution.
-- Extract the last name using RIGHT,
-- REVERSE and CHARINDEX.

-- References:
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/right-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/reverse-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql

SELECT
    ContactName,
    RIGHT(
        ContactName,
        CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
    ) AS LastName
FROM dbo.t_w3_schools_customers;