
/*
    Course: IT 143 - Database and Analysis
    Assignment: 6.2 User Defined Functions and Triggers
    Exercise: Last Modified Date
    Step: 5 - Test Trigger
    Student: Francisco Altamira
*/

USE EC_IT143_DA;
GO

-- Step 1: Display the existing customer records

SELECT *
FROM dbo.t_w3_schools_customers;
GO


-- Step 2: Update an existing customer

-- Make sure CustomerID 1 exists before executing.

UPDATE dbo.t_w3_schools_customers
SET CustomerName = 'Test Customer Updated'
WHERE CustomerID = 1;
GO


-- Step 3: Verify the LastModifiedDate update

SELECT
    CustomerID,
    CustomerName,
    LastModifiedDate
FROM dbo.t_w3_schools_customers;
GO

/*
    Expected Result:
    The updated customer should display
    the current date and time in LastModifiedDate.
*/
