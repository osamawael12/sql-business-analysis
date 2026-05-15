CREATE VIEW vw_regional_sales
AS
    SELECT
        Region,
        SUM(Sales) AS Total_Sales
    FROM FactSales
    GROUP BY Region;
