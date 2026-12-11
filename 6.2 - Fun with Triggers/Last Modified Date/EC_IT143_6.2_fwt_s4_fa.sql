USE EC_IT143_DA;
GO

/*********************************************************
NAME: dbo.trg_update_last_modified_date
PURPOSE: Track when a customer record is modified.

MODIFICATION LOG:
Ver      Date          Author
1.0      12/10/2026    Francisco Altamira

NOTES:
This AFTER UPDATE trigger automatically updates
the LastModifiedDate column when a customer changes.
*********************************************************/

CREATE OR ALTER TRIGGER dbo.trg_update_last_modified_date
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent recursive trigger execution.
    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    -- Update the modification date for affected customers.
    UPDATE c
    SET LastModifiedDate = GETDATE()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO