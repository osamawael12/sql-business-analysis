from flask import Flask, jsonify
from flask_cors import CORS
import pyodbc
import pandas as pd

app = Flask(__name__)
CORS(app)

# =========================================
# SQL CONNECTION
# =========================================
conn = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=RetailIntelligenceDB;"
    "Trusted_Connection=yes;"
)

# =========================================
# KPI API
# =========================================
@app.route('/kpis')
def get_kpis():

    query = """
    SELECT *
    FROM vw_dashboard_summary
    """

    df = pd.read_sql(query, conn)

    return jsonify(df.to_dict(orient='records'))

# =========================================
# MONTHLY SALES API
# =========================================
@app.route('/monthly-sales')
def monthly_sales():

    query = """
    SELECT *
    FROM vw_monthly_sales
    """

    df = pd.read_sql(query, conn)

    return jsonify(df.to_dict(orient='records'))

# =========================================
# TOP PRODUCTS API
# =========================================
@app.route('/top-products')
def top_products():

    query = """
    SELECT *
    FROM vw_top_products
    """

    df = pd.read_sql(query, conn)

    return jsonify(df.to_dict(orient='records'))
# =========================================
# REGION SALES API
# =========================================
@app.route('/regional-sales')
def regional_sales():

    query = """
    SELECT
        Region,
        SUM(Sales) AS Total_Sales
    FROM FactSales
    GROUP BY Region
    """

    df = pd.read_sql(query, conn)

    return jsonify(df.to_dict(orient='records'))


# =========================================
# CUSTOMER SEGMENTS API
# =========================================
@app.route('/customer-segments')
def customer_segments():

    query = """
    SELECT
        Customer_Segment,
        COUNT(*) AS Total_Customers
    FROM FactSales
    GROUP BY Customer_Segment
    """

    df = pd.read_sql(query, conn)

    return jsonify(df.to_dict(orient='records'))

# =========================================
# RUN SERVER
# =========================================
if __name__ == '__main__':
    app.run(debug=True)