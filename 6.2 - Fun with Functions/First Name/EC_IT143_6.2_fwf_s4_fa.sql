USE EC_IT143_DA;
GO

-- Step 4: Research and test a solution
-- Extract the first name using LEFT and CHARINDEX.
-- Adding a space handles contacts with only one name.

SELECT
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1)
        AS FirstName
FROM dbo.t_w3_schools_customers;