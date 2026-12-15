USE CLE_Retail_Sales;
GO

-- Query 1: Total Revenue
SELECT SUM(Revenue) AS TotalRevenue
FROM FactSales;


-- Query 2: Total Sales Transactions
SELECT COUNT(*) AS TotalTransactions
FROM FactSales;


-- Query 3: Total Units Sold
SELECT SUM(Quantity) AS TotalUnitsSold
FROM FactSales;


-- Query 4: Monthly Revenue
SELECT
    d.YearNumber,
    d.MonthNumber,
    d.MonthName,
    SUM(s.Revenue) AS MonthlyRevenue
FROM FactSales s
JOIN DimDate d ON s.DateKey = d.DateKey
GROUP BY d.YearNumber, d.MonthNumber, d.MonthName
ORDER BY d.YearNumber, d.MonthNumber;


-- Query 5: Yearly Revenue
SELECT
    d.YearNumber,
    SUM(s.Revenue) AS YearlyRevenue
FROM FactSales s
JOIN DimDate d ON s.DateKey = d.DateKey
GROUP BY d.YearNumber
ORDER BY d.YearNumber;


-- Query 6: Top 10 Products by Revenue
SELECT TOP 10
    p.ProductName,
    SUM(s.Revenue) AS TotalRevenue
FROM FactSales s
JOIN DimProduct p ON s.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalRevenue DESC, p.ProductID;


-- Query 7: Category-wise Revenue
SELECT
    p.Category,
    SUM(s.Revenue) AS TotalRevenue
FROM FactSales s
JOIN DimProduct p ON s.ProductID = p.ProductID
GROUP BY p.Category
ORDER BY TotalRevenue DESC;


-- Query 8: Region-wise Revenue
SELECT
    c.Region,
    SUM(s.Revenue) AS TotalRevenue
FROM FactSales s
JOIN DimCustomer c ON s.CustomerID = c.CustomerID
GROUP BY c.Region
ORDER BY TotalRevenue DESC;


-- Query 9: Top 10 Customers
SELECT TOP 10
    c.CustomerName,
    SUM(s.Revenue) AS TotalSpending
FROM FactSales s
JOIN DimCustomer c ON s.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY TotalSpending DESC, c.CustomerID;


-- Query 10: Average Transaction Value
SELECT
    CAST(AVG(Revenue) AS DECIMAL(12,2))
    AS AverageTransactionValue
FROM FactSales;


-- Query 11: Total Profit and Profit Margin
SELECT
    SUM(Revenue) AS TotalRevenue,
    SUM(TotalCost) AS TotalCost,
    SUM(Revenue - TotalCost) AS TotalProfit,
    CAST(
        100.0 * SUM(Revenue - TotalCost)
        / NULLIF(SUM(Revenue), 0)
        AS DECIMAL(10,2)
    ) AS ProfitMarginPercentage
FROM FactSales;


-- Query 12: Year-over-Year Growth
;WITH YearlySales AS (
    SELECT
        d.YearNumber,
        SUM(s.Revenue) AS Revenue
    FROM FactSales s
    JOIN DimDate d ON s.DateKey = d.DateKey
    GROUP BY d.YearNumber
),
PreviousYear AS (
    SELECT
        YearNumber,
        Revenue,
        LAG(Revenue) OVER (
            ORDER BY YearNumber
        ) AS PreviousYearRevenue
    FROM YearlySales
)
SELECT
    YearNumber,
    Revenue,
    PreviousYearRevenue,
    CAST(
        100.0 * (Revenue - PreviousYearRevenue)
        / NULLIF(PreviousYearRevenue, 0)
        AS DECIMAL(10,2)
    ) AS YoYGrowthPercentage
FROM PreviousYear
ORDER BY YearNumber;


-- Query 13: Monthly Running Total
;WITH MonthlySales AS (
    SELECT
        d.YearNumber,
        d.MonthNumber,
        SUM(s.Revenue) AS MonthlyRevenue
    FROM FactSales s
    JOIN DimDate d ON s.DateKey = d.DateKey
    GROUP BY d.YearNumber, d.MonthNumber
)
SELECT
    YearNumber,
    MonthNumber,
    MonthlyRevenue,
    SUM(MonthlyRevenue) OVER (
        ORDER BY YearNumber, MonthNumber
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS RunningTotal
FROM MonthlySales
ORDER BY YearNumber, MonthNumber;


-- Query 14: Customer Ranking
;WITH CustomerSales AS (
    SELECT
        c.CustomerID,
        c.CustomerName,
        SUM(s.Revenue) AS TotalRevenue
    FROM FactSales s
    JOIN DimCustomer c ON s.CustomerID = c.CustomerID
    GROUP BY c.CustomerID, c.CustomerName
)
SELECT
    CustomerName,
    TotalRevenue,
    DENSE_RANK() OVER (
        ORDER BY TotalRevenue DESC
    ) AS CustomerRank
FROM CustomerSales
ORDER BY CustomerRank;


-- Query 15: Best Product in Each Category
;WITH ProductSales AS (
    SELECT
        p.Category,
        p.ProductID,
        p.ProductName,
        SUM(s.Revenue) AS TotalRevenue
    FROM FactSales s
    JOIN DimProduct p ON s.ProductID = p.ProductID
    GROUP BY p.Category, p.ProductID, p.ProductName
),
RankedProducts AS (
    SELECT
        Category,
        ProductName,
        TotalRevenue,
        ROW_NUMBER() OVER (
            PARTITION BY Category
            ORDER BY TotalRevenue DESC, ProductID
        ) AS ProductRank
    FROM ProductSales
)
SELECT
    Category,
    ProductName,
    TotalRevenue
FROM RankedProducts
WHERE ProductRank = 1;

-- Final Validation: SQL vs Power BI

USE CLE_Retail_Sales;

SELECT
    SUM(Revenue) AS TotalRevenue,
    SUM(Revenue - TotalCost) AS TotalProfit,
    COUNT(*) AS TotalTransactions
FROM FactSales;