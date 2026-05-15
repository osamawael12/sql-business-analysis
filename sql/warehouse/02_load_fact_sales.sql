INSERT INTO FactSales (

    Row_ID,
    Order_ID,
    Order_Priority,

    Order_Date,
    Ship_Date,

    Customer_ID,
    Customer_Name,
    Customer_Segment,

    Product_Category,
    Product_Sub_Category,
    Product_Container,
    Product_Name,

    Country,
    Region,
    State_or_Province,
    City,
    Postal_Code,

    Sales,
    Profit,
    Discount,

    Unit_Price,
    Shipping_Cost,

    Quantity_ordered_new,

    Product_Base_Margin
)

SELECT

    Row_ID,
    Order_ID,
    Order_Priority,

    Order_Date,
    Ship_Date,

    Customer_ID,
    Customer_Name,
    Customer_Segment,

    Product_Category,
    Product_Sub_Category,
    Product_Container,
    Product_Name,

    Country,
    Region,
    State_or_Province,
    City,
    Postal_Code,

    Sales,
    Profit,
    Discount,

    Unit_Price,
    Shipping_Cost,

    Quantity_ordered_new,

    Product_Base_Margin

FROM stg_retail;
