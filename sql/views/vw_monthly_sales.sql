CREATE VIEW vw_monthly_sales AS
SELECT 
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    SUM(Sales) AS Monthly_Revenue
FROM FactSales
GROUP BY YEAR(Order_Date), MONTH(Order_Date);