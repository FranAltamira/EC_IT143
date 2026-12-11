USE EC_IT143_DA;
GO

-- Step 6: Compare UDF results to ad hoc query results.

SELECT
    ContactName,
    RIGHT(
        ContactName,
        CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
    ) AS AdHoc_LastName,
    dbo.fn_get_last_name(ContactName) AS UDF_LastName
FROM dbo.t_w3_schools_customers;