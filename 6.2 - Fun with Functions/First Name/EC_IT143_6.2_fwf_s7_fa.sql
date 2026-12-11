USE EC_IT143_DA;
GO

-- Step 7: Perform a zero results expected test.

WITH cte AS
(
    SELECT
        ContactName,
        LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1)
            AS AdHoc_FirstName,
        dbo.fn_get_first_name(ContactName)
            AS UDF_FirstName
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM cte
WHERE AdHoc_FirstName <> UDF_FirstName;