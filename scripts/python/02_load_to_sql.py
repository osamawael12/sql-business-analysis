import pandas as pd
import pyodbc

# =====================================================
# 1. LOAD EXCEL FILE
# =====================================================
file_path = r"C:\Users\Admin\OneDrive\Desktop\my_project\sql-business-analysis\data\raw\SuperStoreUS-2015.xlsx"

df = pd.read_excel(file_path)

print("✅ Excel Loaded Successfully")
print("Total Rows:", len(df))

# =====================================================
# 2. CLEAN & STANDARDIZE COLUMN NAMES
# =====================================================
df.columns = (
    df.columns
    .str.strip()
    .str.replace(" ", "_")
    .str.replace("-", "_")
)

print("\n✅ Cleaned Columns:")
print(df.columns.tolist())

# =====================================================
# 3. FIX DATE COLUMNS
# =====================================================
df["Order_Date"] = pd.to_datetime(df["Order_Date"], errors="coerce")
df["Ship_Date"] = pd.to_datetime(df["Ship_Date"], errors="coerce")

# =====================================================
# 4. CONNECT TO SQL SERVER
# =====================================================
conn = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=RetailIntelligenceDB;"
    "Trusted_Connection=yes;"
)

cursor = conn.cursor()

print("\n✅ Connected To SQL Server")

# =====================================================
# 5. INSERT QUERY
# =====================================================
insert_query = """
INSERT INTO stg_retail (
    Row_ID,
    Order_ID,
    Order_Priority,
    Discount,
    Unit_Price,
    Shipping_Cost,
    Customer_ID,
    Customer_Name,
    Ship_Mode,
    Customer_Segment,
    Product_Category,
    Product_Sub_Category,
    Product_Container,
    Product_Name,
    Product_Base_Margin,
    Country,
    Region,
    State_or_Province,
    City,
    Postal_Code,
    Order_Date,
    Ship_Date,
    Profit,
    Quantity_ordered_new,
    Sales
)
VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)
"""

# =====================================================
# 6. INSERT DATA
# =====================================================
for _, row in df.iterrows():

    cursor.execute(insert_query,

        int(row["Row_ID"]),
        int(row["Order_ID"]),
        row["Order_Priority"],

        float(row["Discount"]),
        float(row["Unit_Price"]),
        float(row["Shipping_Cost"]),

        int(row["Customer_ID"]),
        row["Customer_Name"],

        row["Ship_Mode"],
        row["Customer_Segment"],

        row["Product_Category"],
        row["Product_Sub_Category"],
        row["Product_Container"],
        row["Product_Name"],

        None if pd.isna(row["Product_Base_Margin"]) else float(row["Product_Base_Margin"]),

        row["Country"],
        row["Region"],
        row["State_or_Province"],
        row["City"],

        int(row["Postal_Code"]),

        row["Order_Date"],
        row["Ship_Date"],

        float(row["Profit"]),
        int(row["Quantity_ordered_new"]),
        float(row["Sales"])
    )

# =====================================================
# 7. SAVE CHANGES
# =====================================================
conn.commit()

# =====================================================
# 8. CLOSE CONNECTION
# =====================================================
cursor.close()
conn.close()

print("\n🎉 DATA LOADED INTO stg_retail SUCCESSFULLY")
print("✅ ETL PROCESS COMPLETED")