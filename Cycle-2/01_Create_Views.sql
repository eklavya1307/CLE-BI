USE AdventureWorksDW2014;
GO

-- 1. Sales View

CREATE VIEW dbo.C2_Sales AS
SELECT
    SalesOrderNumber AS OrderNo,
    SalesOrderLineNumber AS OrderLine,
    OrderDate,
    ProductKey,
    CustomerKey,
    SalesTerritoryKey AS RegionKey,
    OrderQuantity AS Units,
    SalesAmount AS Revenue,
    TotalProductCost AS LineCost
FROM FactInternetSales;
GO


-- 2. Product View

CREATE VIEW dbo.C2_Product AS
SELECT
    p.ProductKey,
    p.EnglishProductName AS ProductName,
    s.EnglishProductSubcategoryName AS Subcategory,
    c.EnglishProductCategoryName AS Category
FROM DimProduct p

LEFT JOIN DimProductSubcategory s
ON p.ProductSubcategoryKey = s.ProductSubcategoryKey

LEFT JOIN DimProductCategory c
ON s.ProductCategoryKey = c.ProductCategoryKey;
GO


-- 3. Customer View

CREATE VIEW dbo.C2_Customer AS
SELECT
    CustomerKey,
    FirstName,
    LastName,
    Gender,
    EnglishOccupation AS Occupation,
    EnglishEducation AS Education
FROM DimCustomer;
GO


-- 4. Region View

CREATE VIEW dbo.C2_Region AS
SELECT
    SalesTerritoryKey AS RegionKey,
    SalesTerritoryRegion AS Region,
    SalesTerritoryCountry AS Country
FROM DimSalesTerritory;
GO

SELECT TOP 10 * FROM C2_Sales;

SELECT TOP 10 * FROM C2_Product;

SELECT TOP 10 * FROM C2_Customer;

SELECT TOP 10 * FROM C2_Region;