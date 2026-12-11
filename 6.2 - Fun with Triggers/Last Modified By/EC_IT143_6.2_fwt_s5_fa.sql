/*****************************************************************************************
Script:   EC_IT143_6.2_fwt_s5_fa.sql
Course:   EC_IT143 - 6.2 User-Defined Functions and Triggers
Author:   fa
Database: EC_IT143_DA
Purpose:  Step 5 - Test that the trigger works (LastModifiedBy)
*****************************************************************************************/

-- Before
SELECT CustomerID, ContactName, LastModifiedBy
FROM   dbo.t_w3_schools_customers
WHERE  CustomerID IN (1,2);

-- Update two rows (a no-op change is enough to fire the trigger)
UPDATE dbo.t_w3_schools_customers
SET    City = City
WHERE  CustomerID IN (1,2);

-- After: LastModifiedBy should now show your login (SUSER_SNAME())
SELECT CustomerID, ContactName, LastModifiedBy
FROM   dbo.t_w3_schools_customers
WHERE  CustomerID IN (1,2);

-- Rows NOT updated must keep their old value
SELECT TOP 5 CustomerID, LastModifiedBy
FROM   dbo.t_w3_schools_customers
WHERE  CustomerID NOT IN (1,2);