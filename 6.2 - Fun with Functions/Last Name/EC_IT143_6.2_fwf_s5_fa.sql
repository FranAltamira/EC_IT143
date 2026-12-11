USE EC_IT143_DA;
GO

/*********************************************************
NAME: dbo.fn_get_last_name
PURPOSE: Extract the last name from a contact name.

MODIFICATION LOG:
Ver      Date          Author
1.0      12/08/2026    Francisco Altamira

RUNTIME:
Not measured.

NOTES:
Extracts the last word from a contact name.

REFERENCES:
https://learn.microsoft.com/en-us/sql/t-sql/functions/right-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/functions/reverse-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
*********************************************************/

CREATE OR ALTER FUNCTION dbo.fn_get_last_name
(
    @ContactName NVARCHAR(255)
)
RETURNS NVARCHAR(255)
AS
BEGIN

    -- Declare the return variable.
    DECLARE @LastName NVARCHAR(255);

    -- Extract the last word.
    SET @LastName = RIGHT(
        @ContactName,
        CHARINDEX(' ', REVERSE(@ContactName) + ' ') - 1
    );

    RETURN @LastName;

END;
GO