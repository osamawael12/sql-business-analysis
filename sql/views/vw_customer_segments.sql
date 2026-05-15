CREATE VIEW vw_customer_segments
AS
    SELECT
        Customer_Segment,
        COUNT(*) AS Total_Customers
    FROM FactSales
    GROUP BY Customer_Segment;
