/* =========================================
   CUSTOMER ANALYTICS + RFM SEGMENTATION
========================================= */

-- =========================================
-- 1. TOTAL CUSTOMERS
-- =========================================
SELECT
    COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM FactSales;


-- =========================================
-- 2. REPEAT CUSTOMERS
-- =========================================
WITH CustomerOrders AS (
    SELECT
        Customer_ID,
        COUNT(DISTINCT Order_ID) AS Total_Orders
    FROM FactSales
    GROUP BY Customer_ID
)
SELECT
    COUNT(*) AS Repeat_Customers
FROM CustomerOrders
WHERE Total_Orders > 1;


-- =========================================
-- 3. TOP CUSTOMERS BY REVENUE
-- =========================================
SELECT TOP 10
    Customer_ID,
    Customer_Name,
    SUM(Sales) AS Total_Revenue
FROM FactSales
GROUP BY Customer_ID, Customer_Name
ORDER BY Total_Revenue DESC;


-- =========================================
-- 4. CUSTOMER LIFETIME VALUE (CLV)
-- =========================================
SELECT
    Customer_ID,
    Customer_Name,
    SUM(Sales) AS CLV
FROM FactSales
GROUP BY Customer_ID, Customer_Name;


-- =========================================
-- 5. RFM SEGMENTATION
-- =========================================
WITH RFM AS (
    SELECT
        Customer_ID,
        Customer_Name,

        -- Recency (days since last order)
        DATEDIFF(DAY, MAX(Order_Date), GETDATE()) AS Recency,

        -- Frequency
        COUNT(DISTINCT Order_ID) AS Frequency,

        -- Monetary
        SUM(Sales) AS Monetary

    FROM FactSales
    GROUP BY Customer_ID, Customer_Name
),

RFM_SCORES AS (
    SELECT
        *,
        NTILE(5) OVER (ORDER BY Recency ASC) AS R_Score,
        NTILE(5) OVER (ORDER BY Frequency DESC) AS F_Score,
        NTILE(5) OVER (ORDER BY Monetary DESC) AS M_Score
    FROM RFM
)

SELECT
    Customer_ID,
    Customer_Name,
    Recency,
    Frequency,
    Monetary,
    R_Score,
    F_Score,
    M_Score,

    CONCAT(R_Score, F_Score, M_Score) AS RFM_Segment,

    CASE
        WHEN R_Score >= 4 AND F_Score >= 4 THEN 'Champions'
        WHEN R_Score >= 3 AND F_Score >= 3 THEN 'Loyal Customers'
        WHEN R_Score <= 2 AND F_Score >= 4 THEN 'At Risk'
        WHEN R_Score <= 2 AND F_Score <= 2 THEN 'Lost Customers'
        ELSE 'Potential Customers'
    END AS Customer_Group

FROM RFM_SCORES;