CREATE DATABASE CLE_Retail_Sales;
GO
USE CLE_Retail_Sales;
GO

SELECT DB_NAME() AS CurrentDatabase;

CREATE TABLE DimCustomer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    Region VARCHAR(50)
);

CREATE TABLE DimProduct (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2),
    UnitCost DECIMAL(10,2)
);

CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE NOT NULL,
    MonthNumber INT,
    MonthName VARCHAR(20),
    QuarterNumber INT,
    YearNumber INT
);

CREATE TABLE FactSales (
    SalesID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    ProductID INT NOT NULL,
    DateKey INT NOT NULL,
    Quantity INT NOT NULL,
    Revenue DECIMAL(12,2) NOT NULL,
    TotalCost DECIMAL(12,2) NOT NULL,

    FOREIGN KEY (CustomerID)
        REFERENCES DimCustomer(CustomerID),

    FOREIGN KEY (ProductID)
        REFERENCES DimProduct(ProductID),

    FOREIGN KEY (DateKey)
        REFERENCES DimDate(DateKey)
);

INSERT INTO DimCustomer
(CustomerID, CustomerName, City, Region)
VALUES
(1, 'Aarav Sharma', 'Delhi', 'North'),
(2, 'Priya Gupta', 'Mumbai', 'West'),
(3, 'Rahul Verma', 'Bengaluru', 'South'),
(4, 'Neha Singh', 'Kolkata', 'East'),
(5, 'Rohan Mehta', 'Jaipur', 'North'),
(6, 'Ananya Jain', 'Pune', 'West'),
(7, 'Vivek Kumar', 'Chennai', 'South'),
(8, 'Simran Kaur', 'Chandigarh', 'North'),
(9, 'Karan Shah', 'Ahmedabad', 'West'),
(10, 'Ishita Roy', 'Patna', 'East'),
(11, 'Arjun Yadav', 'Rewari', 'North'),
(12, 'Meera Patel', 'Surat', 'West'),
(13, 'Aditya Rao', 'Hyderabad', 'South'),
(14, 'Kavya Das', 'Bhubaneswar', 'East'),
(15, 'Sahil Kapoor', 'Ambala', 'North');

SELECT * FROM DimCustomer;

INSERT INTO DimProduct
(ProductID, ProductName, Category, UnitPrice, UnitCost)
VALUES
(1, 'Laptop', 'Electronics', 55000, 44000),
(2, 'Smartphone', 'Electronics', 25000, 19000),
(3, 'Headphones', 'Electronics', 2500, 1500),
(4, 'Keyboard', 'Electronics', 1500, 900),
(5, 'T-Shirt', 'Clothing', 800, 400),
(6, 'Jeans', 'Clothing', 1800, 1000),
(7, 'Jacket', 'Clothing', 3000, 1800),
(8, 'Office Chair', 'Furniture', 6500, 4500),
(9, 'Study Table', 'Furniture', 8500, 6000),
(10, 'Bookshelf', 'Furniture', 4500, 3000),
(11, 'Running Shoes', 'Footwear', 3500, 2100),
(12, 'Sneakers', 'Footwear', 2800, 1600),
(13, 'Sandals', 'Footwear', 1200, 650),
(14, 'Backpack', 'Accessories', 1600, 900),
(15, 'Watch', 'Accessories', 5000, 3200);

SELECT * FROM DimProduct;

;WITH DateSeries AS (
    SELECT CAST('2023-01-01' AS DATE) AS FullDate

    UNION ALL

    SELECT DATEADD(DAY, 1, FullDate)
    FROM DateSeries
    WHERE FullDate < '2025-12-31'
)

INSERT INTO DimDate
(DateKey, FullDate, MonthNumber,
 MonthName, QuarterNumber, YearNumber)

SELECT
    CONVERT(INT, CONVERT(CHAR(8), FullDate, 112)),
    FullDate,
    MONTH(FullDate),
    DATENAME(MONTH, FullDate),
    DATEPART(QUARTER, FullDate),
    YEAR(FullDate)
FROM DateSeries
OPTION (MAXRECURSION 0);

SELECT TOP 10 *
FROM DimDate
ORDER BY FullDate;

;WITH Numbers AS (
    SELECT 1 AS N

    UNION ALL

    SELECT N + 1
    FROM Numbers
    WHERE N < 1000
),
SalesData AS (
    SELECT
        N AS SalesID,
        ((N * 7 + N / 15) % 15) + 1 AS CustomerID,
        ((N * 11 + N / 7) % 15) + 1 AS ProductID,

        DATEADD(
            DAY,
            (N * 37) % 1096,
            CAST('2023-01-01' AS DATE)
        ) AS SaleDate,

        (N % 5) + 1 AS Quantity

    FROM Numbers
)

INSERT INTO FactSales
(SalesID, CustomerID, ProductID,
 DateKey, Quantity, Revenue, TotalCost)

SELECT
    s.SalesID,
    s.CustomerID,
    s.ProductID,
    d.DateKey,
    s.Quantity,
    s.Quantity * p.UnitPrice,
    s.Quantity * p.UnitCost

FROM SalesData s

INNER JOIN DimProduct p
    ON s.ProductID = p.ProductID

INNER JOIN DimDate d
    ON s.SaleDate = d.FullDate

OPTION (MAXRECURSION 0);

SELECT 'Customers' AS TableName,
       COUNT(*) AS TotalRows
FROM DimCustomer

UNION ALL

SELECT 'Products', COUNT(*)
FROM DimProduct

UNION ALL

SELECT 'Dates', COUNT(*)
FROM DimDate

UNION ALL

SELECT 'Sales', COUNT(*)
FROM FactSales;

