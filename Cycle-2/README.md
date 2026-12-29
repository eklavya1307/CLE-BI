# Cycle 2 - Power BI in Depth

## Project Overview

This project focuses on analysing retail sales data using
Power BI and SQL Server. The objective is to build an
interactive report that provides insights into sales,
product performance and customer behaviour.

## Dataset

- AdventureWorksDW2014
- Microsoft SQL Server Express 2014
- 60,398 sales transaction lines
- 18,484 purchasing customers

## Tools Used

- SQL Server Management Studio
- Power BI Desktop
- Power Query
- DAX

## Data Modelling

A star schema was implemented using one fact table
and four dimension tables.

- FactSales
- DimCustomer
- DimProduct
- DimRegion
- DimDate

Each row in the fact table represents one sales
order line.

## Power Query Transformations

- Renamed tables and columns
- Corrected data types
- Handled missing values
- Removed unnecessary spaces
- Created customer full names
- Standardised gender values

## DAX Measures

Created 26 DAX measures covering:

- Sales and profitability
- Customer and order analysis
- Time intelligence
- Year-over-year growth
- Month-over-month growth
- Rolling three-month sales
- Product and customer ranking
- Top N analysis

## Report Pages

### Executive Summary
Provides an overview of sales, profit, orders,
customers and regional performance.

### Product Analysis
Provides category-level analysis, product ranking,
drill-down and top-performing products.

### Customer Analysis
Provides insights into customer demographics,
purchasing behaviour and sales contribution.

## Advanced Features

- Drill-down
- Drill-through
- Report page tooltips
- Bookmarks and reset filters
- Field parameters
- Region-based row-level security

## Key Business Metrics

| Metric | Value |
|---|---:|
| Total Sales | 29.36M |
| Total Profit | 12.08M |
| Total Orders | 27,659 |
| Total Customers | 18,484 |
| Profit Margin | 41.15% |

## Row-Level Security

Region-based security roles were created for
Australia, Canada and France.

## Deployment Status

The Power BI Desktop report has been developed.
Publishing to the CLE workspace and online RLS
configuration are pending workspace access.

## Author

Eklavya