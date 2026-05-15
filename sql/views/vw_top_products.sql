CREATE VIEW vw_top_products AS
SELECT TOP 5
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM FactSales
GROUP BY Product_Name
ORDER BY Total_Sales DESC;