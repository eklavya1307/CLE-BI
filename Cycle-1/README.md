**CLE Cycle 1 – Data and BI Foundations**



**Organization:Celebal Technologies**  

**Submitted by: Eklavya**



**1. Project Objective**



To develop a business intelligence solution using SQL Server and Power BI to analyse retail sales performance.



**2. Tools and Technologies**



\- Microsoft SQL Server

\- SQL Server Management Studio (SSMS)

\- Microsoft Power BI Desktop

\- SQL

\- DAX



**3. Dataset Overview**



The project uses a synthetic retail sales dataset containing 1,000 sales records covering the period 2023–2025.



**4. SQL Implementation**



Implemented 15 business queries covering revenue analysis, profit analysis, customer ranking, product performance, monthly sales trends, year-over-year growth and running totals using joins, aggregations, CTEs and window functions.



**5. Data Modelling**



Designed a star schema consisting of four tables:



\- FactSales

\- DimCustomer

\- DimProduct

\- DimDate



The dimension tables are connected to the central fact table using one-to-many relationships.



**6. Grain Justification**



Each row in the FactSales table represents a single sales transaction line for a specific customer, product and date.



This grain preserves detailed sales information and enables flexible analysis across products, customers, regions and time periods.



**7. Power BI Report**



The interactive report contains:



\- Monthly Revenue Trend

\- Revenue by Category

\- Revenue by Region

\- Year Slicer

\- Total Revenue KPI

\- Total Profit KPI

\- Total Transactions KPI



**8. Key Business Insights**



\- Total Revenue: Approximately 24.29 million

\- Total Profit: Approximately 6.50 million

\- Total Transactions: 1,000

\- Highest Revenue-Generating Category: Electronics

\- Highest Revenue-Generating Region: North



**9. Conclusion**



This project demonstrates the practical implementation of SQL-based business analysis, dimensional data modelling and interactive reporting using Power BI. It establishes a strong foundation for upcoming CLE cycles.

