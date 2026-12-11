USE EC_IT143_DA;
GO

-- Step 7: Perform a zero results expected test.

WITH cte AS
(
    SELECT
        ContactName,
        RIGHT(
            ContactName,
            CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
        ) AS AdHoc_LastName,
        dbo.fn_get_last_name(ContactName) AS UDF_LastName
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM cte
WHERE AdHoc_LastName <> UDF_LastName;