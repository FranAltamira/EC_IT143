
/*
    Course: IT 143 - Database and Analysis
    Assignment: 6.2 User Defined Functions and Triggers
    Exercise: Last Modified By
    Step: 3 - Research and Test a Solution
    Student: Francisco Altamira

    Research:
    SQL Server provides the SUSER_NAME()
    function to identify the current login user.

    Source:
    https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql

    Test:
    Execute SUSER_NAME() to identify
    the current SQL Server login.
*/

USE EC_IT143_DA;
GO

-- Test the current SQL Server login

SELECT SUSER_NAME() AS ServerUser;
GO
