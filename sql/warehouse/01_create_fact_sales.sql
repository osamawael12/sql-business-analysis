CREATE TABLE FactSales (

    SalesKey INT IDENTITY(1,1) PRIMARY KEY,

    Row_ID INT,
    Order_ID INT,
    Order_Priority NVARCHAR(50),

    Order_Date DATE,
    Ship_Date DATE,

    Customer_ID INT,
    Customer_Name NVARCHAR(100),
    Customer_Segment NVARCHAR(50),

    Product_Category NVARCHAR(50),
    Product_Sub_Category NVARCHAR(50),
    Product_Container NVARCHAR(50),
    Product_Name NVARCHAR(255),

    Country NVARCHAR(50),
    Region NVARCHAR(50),
    State_or_Province NVARCHAR(50),
    City NVARCHAR(50),
    Postal_Code INT,

    Sales FLOAT,
    Profit FLOAT,
    Discount FLOAT,

    Unit_Price FLOAT,
    Shipping_Cost FLOAT,

    Quantity_ordered_new INT,

    Product_Base_Margin FLOAT

);
