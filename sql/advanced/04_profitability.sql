/* =========================================
   PROFITABILITY ANALYSIS
========================================= */

-- =========================================
-- PROFIT BY CATEGORY
-- =========================================
SELECT
    Product_Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,

    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100,
        2
    ) AS Profit_Margin
FROM FactSales
GROUP BY Product_Category
ORDER BY Profit_Margin DESC;


-- =========================================
-- PROFIT BY REGION
-- =========================================
SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM FactSales
GROUP BY Region
ORDER BY Total_Profit DESC;


-- =========================================
-- LOSS MAKING PRODUCTS
-- =========================================
SELECT TOP 10
    Product_Name,
    SUM(Profit) AS Total_Profit
FROM FactSales
GROUP BY Product_Name
ORDER BY Total_Profit ASC;