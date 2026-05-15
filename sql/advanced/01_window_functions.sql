/* =========================================
   WINDOW FUNCTIONS & TREND ANALYTICS
========================================= */

-- =========================================
-- 1. SALES RANKING (RANK)
-- =========================================
SELECT
    Order_ID,
    Customer_Name,
    Product_Name,
    Sales,

    RANK() OVER (
        ORDER BY Sales DESC
    ) AS Sales_Rank

FROM FactSales;


-- =========================================
-- 2. TOP PRODUCTS (DENSE_RANK)
-- =========================================
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales,

    DENSE_RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS Product_Rank

FROM FactSales
GROUP BY Product_Name;


-- =========================================
-- 3. SALES TREND WITH LAG (Growth Analysis)
-- =========================================
WITH MonthlySales AS (
    SELECT
        YEAR(Order_Date) AS Order_Year,
        MONTH(Order_Date) AS Order_Month,
        SUM(Sales) AS Monthly_Revenue
    FROM FactSales
    GROUP BY YEAR(Order_Date), MONTH(Order_Date)
)

SELECT
    Order_Year,
    Order_Month,
    Monthly_Revenue,

    LAG(Monthly_Revenue) OVER (
        ORDER BY Order_Year, Order_Month
    ) AS Previous_Month,

    Monthly_Revenue -
    LAG(Monthly_Revenue) OVER (
        ORDER BY Order_Year, Order_Month
    ) AS Growth

FROM MonthlySales;


-- =========================================
-- 4. MOVING AVERAGE (3 MONTH TREND)
-- =========================================
WITH MonthlySales AS (
    SELECT
        YEAR(Order_Date) AS Order_Year,
        MONTH(Order_Date) AS Order_Month,
        SUM(Sales) AS Monthly_Revenue
    FROM FactSales
    GROUP BY YEAR(Order_Date), MONTH(Order_Date)
)

SELECT
    Order_Year,
    Order_Month,
    Monthly_Revenue,

    AVG(Monthly_Revenue) OVER (
        ORDER BY Order_Year, Order_Month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Moving_Avg_3_Months

FROM MonthlySales;


-- =========================================
-- 5. CUSTOMER RANKING BY PROFIT
-- =========================================
SELECT
    Customer_ID,
    Customer_Name,
    SUM(Profit) AS Total_Profit,

    ROW_NUMBER() OVER (
        ORDER BY SUM(Profit) DESC
    ) AS Profit_Rank

FROM FactSales
GROUP BY Customer_ID, Customer_Name;


-- =========================================
-- 6. DAILY SALES TREND
-- =========================================
SELECT
    Order_Date,
    SUM(Sales) AS Daily_Sales,

    LAG(SUM(Sales)) OVER (
        ORDER BY Order_Date
    ) AS Previous_Day_Sales

FROM FactSales
GROUP BY Order_Date;