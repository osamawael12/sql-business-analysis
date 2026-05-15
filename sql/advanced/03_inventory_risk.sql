/* =========================================
   INVENTORY RISK ANALYSIS
========================================= */

-- =========================================
-- PRODUCT DEMAND LEVEL
-- =========================================
SELECT
    Product_Name,

    SUM(Quantity_ordered_new) AS Total_Units_Sold,

    CASE
        WHEN SUM(Quantity_ordered_new) < 20 THEN 'Low Demand'
        WHEN SUM(Quantity_ordered_new) BETWEEN 20 AND 100 THEN 'Medium Demand'
        ELSE 'High Demand'
    END AS Demand_Level

FROM FactSales
GROUP BY Product_Name;


-- =========================================
-- LOW MOVING PRODUCTS (RISK)
-- =========================================
SELECT TOP 10
    Product_Name,
    SUM(Quantity_ordered_new) AS Units_Sold,
    SUM(Sales) AS Revenue
FROM FactSales
GROUP BY Product_Name
ORDER BY Units_Sold ASC;