CREATE TABLE stg_retail (

    Row_ID INT,
    Order_ID INT,
    Order_Priority NVARCHAR(50),

    Discount FLOAT,
    Unit_Price FLOAT,
    Shipping_Cost FLOAT,

    Customer_ID INT,
    Customer_Name NVARCHAR(100),

    Ship_Mode NVARCHAR(50),
    Customer_Segment NVARCHAR(50),

    Product_Category NVARCHAR(50),
    Product_Sub_Category NVARCHAR(50),
    Product_Container NVARCHAR(50),
    Product_Name NVARCHAR(255),

    Product_Base_Margin FLOAT,

    Country NVARCHAR(50),
    Region NVARCHAR(50),
    State_or_Province NVARCHAR(50),
    City NVARCHAR(50),

    Postal_Code INT,

    Order_Date DATE,
    Ship_Date DATE,

    Profit FLOAT,
    Quantity_ordered_new INT,
    Sales FLOAT

);
