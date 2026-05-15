/* =========================================
   REVENUE KPI ANALYSIS
========================================= */

-- =========================================
-- 1. TOTAL REVENUE
-- =========================================
SELECT
    SUM(Sales) AS Total_Revenue
FROM FactSales;


-- =========================================
-- 2. TOTAL PROFIT
-- =========================================
SELECT
    SUM(Profit) AS Total_Profit
FROM FactSales;


-- =========================================
-- 3. TOTAL ORDERS
-- =========================================
SELECT
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM FactSales;


-- =========================================
-- 4. AVERAGE ORDER VALUE
-- =========================================
SELECT
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Order_ID),
        2
    ) AS Avg_Order_Value
FROM FactSales;


-- =========================================
-- 5. PROFIT MARGIN %
-- =========================================
SELECT
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100,
        2
    ) AS Profit_Margin_Percentage
FROM FactSales;


-- =========================================
-- 6. TOTAL QUANTITY SOLD
-- =========================================
SELECT
    SUM(Quantity_ordered_new) AS Total_Quantity_Sold
FROM FactSales;


-- =========================================
-- 7. MONTHLY REVENUE TREND
-- =========================================
SELECT

    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,

    SUM(Sales) AS Monthly_Revenue,
    SUM(Profit) AS Monthly_Profit

FROM FactSales

GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date)

ORDER BY
    Order_Year,
    Order_Month;