import pandas as pd

# =========================
# 1. LOAD DATA
# =========================
file_path = r"C:\Users\Admin\OneDrive\Desktop\my_project\sql-business-analysis\data\raw\SuperStoreUS-2015.xlsx"
df = pd.read_excel(file_path)

print("✅ Original Shape:", df.shape)

# =========================
# 2. CLEAN COLUMN NAMES
# =========================
df.columns = df.columns.str.strip()

# =========================
# 3. RENAME TO SQL STANDARD (IMPORTANT)
# =========================
df = df.rename(columns={
    "Row ID": "Row_ID",
    "Order Priority": "Order_Priority",
    "Unit Price": "Unit_Price",
    "Shipping Cost": "Shipping_Cost",
    "Customer ID": "Customer_ID",
    "Ship Mode": "Ship_Mode",
    "Customer Segment": "Customer_Segment",
    "Product Category": "Product_Category",
    "Product Sub-Category": "Product_Sub_Category",
    "Product Container": "Product_Container",
    "Product Base Margin": "Product_Base_Margin",
    "State or Province": "State_or_Province",
    "Quantity ordered new": "Quantity_ordered_new",
    "Order Date": "Order_Date",
    "Ship Date": "Ship_Date",
    "Order ID": "Order_ID"
})

# =========================
# 4. DATA TYPE FIX
# =========================
df["Order_Date"] = pd.to_datetime(df["Order_Date"], errors="coerce")
df["Ship_Date"] = pd.to_datetime(df["Ship_Date"], errors="coerce")

# =========================
# 5. NULL HANDLING
# =========================
# Product_Base_Margin فيها nulls
# هنسيبها زي ما هي (أفضل للمشروع الحقيقي)

# =========================
# 6. VALIDATION CHECKS
# =========================
print("\n🔹 FINAL COLUMNS:")
print(df.columns.tolist())

print("\n🔹 MISSING VALUES:")
print(df.isnull().sum())

print("\n🔹 DATA TYPES:")
print(df.dtypes)

print("\n🔹 SAMPLE DATA:")
print(df.head())

print("\n✅ DATA READY FOR SQL LOADING")