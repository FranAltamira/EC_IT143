USE EC_IT143_DA;
GO

/*********************************************************
NAME: dbo.fn_get_first_name
PURPOSE: Extract the first name from a contact name.

MODIFICATION LOG:
Ver      Date          Author           Description
-----    ----------    ---------------  -----------------
1.0      12/07/2026    Francisco Altamira Initial creation

RUNTIME:
Approximately 1 second

NOTES:
This function extracts the first word from a contact name.

REFERENCES:
https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
*********************************************************/

CREATE OR ALTER FUNCTION dbo.fn_get_first_name
(
    @ContactName NVARCHAR(255)
)
RETURNS NVARCHAR(255)
AS
BEGIN

    -- Declare the return variable.
    DECLARE @FirstName NVARCHAR(255);

    -- Extract the characters before the first space.
    SET @FirstName = LEFT(
        @ContactName,
        CHARINDEX(' ', @ContactName + ' ') - 1
    );

    -- Return the first name.
    RETURN @FirstName;

END;
GO