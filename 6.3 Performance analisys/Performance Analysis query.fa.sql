/***************************************************************
 Script:      W6_3_Performance_Analysis_Missing_Indexes.sql
 Purpose:     Generate missing index recommendations, create the
              indexes, and compare performance before and after.
 Database:    AdventureWorks
****************************************************************/

USE AdventureWorks2022;   -- change to AdventureWorks2019/2022 if needed
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

/* ============================================================
   QUERY 1: Person.Address filtered by City (unindexed varchar)
   Turn on "Include Actual Execution Plan" (Ctrl+M) first.
   ============================================================ */

-- BEFORE index
SELECT pa.AddressID, pa.AddressLine1, pa.City, pa.PostalCode
FROM   Person.Address AS pa
WHERE  pa.City = 'Bothell';
GO

-- Index created from the Missing Index Details recommendation
CREATE NONCLUSTERED INDEX IX_Address_City
ON Person.Address (City)
INCLUDE (AddressLine1, PostalCode);
GO

-- AFTER index (compare Estimated Subtree Cost and runtime)
SELECT pa.AddressID, pa.AddressLine1, pa.City, pa.PostalCode
FROM   Person.Address AS pa
WHERE  pa.City = 'Bothell';
GO


/* ============================================================
   QUERY 2: Sales.SalesOrderDetail filtered by CarrierTrackingNumber
   ============================================================ */

-- BEFORE index
SELECT sod.SalesOrderID, sod.ProductID, sod.OrderQty, sod.LineTotal
FROM   Sales.SalesOrderDetail AS sod
WHERE  sod.CarrierTrackingNumber = '4911-403C-98';
GO

-- Index created from the Missing Index Details recommendation
CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_CarrierTrackingNumber
ON Sales.SalesOrderDetail (CarrierTrackingNumber)
INCLUDE (ProductID, OrderQty, UnitPrice, UnitPriceDiscount);
GO

-- AFTER index
SELECT sod.SalesOrderID, sod.ProductID, sod.OrderQty, sod.LineTotal
FROM   Sales.SalesOrderDetail AS sod
WHERE  sod.CarrierTrackingNumber = '4911-403C-98';
GO


/* ============================================================
   QUERY 3 (optional extra): Person.Person filtered by FirstName
   ============================================================ */

-- BEFORE index
SELECT p.BusinessEntityID, p.FirstName, p.LastName
FROM   Person.Person AS p
WHERE  p.FirstName = 'Kim';
GO

-- Index created from the Missing Index Details recommendation
CREATE NONCLUSTERED INDEX IX_Person_FirstName
ON Person.Person (FirstName)
INCLUDE (LastName);
GO

-- AFTER index
SELECT p.BusinessEntityID, p.FirstName, p.LastName
FROM   Person.Person AS p
WHERE  p.FirstName = 'Kim';
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO