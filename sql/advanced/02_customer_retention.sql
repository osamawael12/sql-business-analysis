/* =========================================
   CUSTOMER RETENTION ANALYSIS
========================================= */

-- =========================================
-- 1. CUSTOMER ORDER FREQUENCY
-- =========================================
WITH CustomerOrders AS (
    SELECT
        Customer_ID,
        Customer_Name,
        COUNT(DISTINCT Order_ID) AS Total_Orders
    FROM FactSales
    GROUP BY Customer_ID, Customer_Name
)
SELECT
    Customer_ID,
    Customer_Name,
    Total_Orders,

    CASE
        WHEN Total_Orders = 1 THEN 'One-Time'
        WHEN Total_Orders BETWEEN 2 AND 5 THEN 'Repeat'
        ELSE 'Loyal'
    END AS Customer_Type
FROM CustomerOrders;


-- =========================================
-- 2. ACTIVE vs INACTIVE CUSTOMERS
-- =========================================
WITH LastOrder AS (
    SELECT
        Customer_ID,
        MAX(Order_Date) AS Last_Order_Date
    FROM FactSales
    GROUP BY Customer_ID
)
SELECT
    Customer_ID,
    Last_Order_Date,

    DATEDIFF(DAY, Last_Order_Date, GETDATE()) AS Days_Since_Last_Order,

    CASE
        WHEN DATEDIFF(DAY, Last_Order_Date, GETDATE()) <= 90 THEN 'Active'
        WHEN DATEDIFF(DAY, Last_Order_Date, GETDATE()) BETWEEN 91 AND 180 THEN 'At Risk'
        ELSE 'Inactive'
    END AS Customer_Status
FROM LastOrder;