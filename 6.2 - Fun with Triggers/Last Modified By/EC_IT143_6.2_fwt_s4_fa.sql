
/*
    Course: IT 143 - Database and Analysis
    Assignment: 6.2 User Defined Functions and Triggers
    Exercise: Last Modified By
    Step: 4 - Create an AFTER UPDATE Trigger
    Student: Francisco Altamira

    Purpose:
    Track which SQL Server user last modified
    each customer record.
*/

USE EC_IT143_DA;
GO

/*
    Course: IT 143 - Database and Analysis
    Assignment: 6.2 User Defined Functions and Triggers
    Exercise: Last Modified By
    Step: 4 - Create an AFTER UPDATE Trigger
    Student: Francisco Altamira

    Purpose:
    Track which SQL Server user last modified
    each customer record.
*/

-- Step 1: Add a column to store the SQL Server user (only if missing)

IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedBy NVARCHAR(128) NULL;
END;
GO

-- Step 2: Create the AFTER UPDATE trigger

CREATE OR ALTER TRIGGER dbo.trg_UpdateLastModifiedBy
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET LastModifiedBy = SUSER_NAME()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO