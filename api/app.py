import os
from flask import Flask, jsonify, send_from_directory
from flask_cors import CORS
import pyodbc
import pandas as pd

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
DASHBOARD_DIR = os.path.join(BASE_DIR, 'dashboard')

app = Flask(__name__, static_folder=DASHBOARD_DIR, static_url_path='')
CORS(app)

@app.route('/')
def index():
    return send_from_directory(os.path.join(DASHBOARD_DIR, 'html'), 'index.html')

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
    SELECT *
    FROM vw_regional_sales
    """

    df = pd.read_sql(query, conn)

    return jsonify(df.to_dict(orient='records'))


# =========================================
# CUSTOMER SEGMENTS API
# =========================================
@app.route('/customer-segments')
def customer_segments():

    query = """
    SELECT *
    FROM vw_customer_segments
    """

    df = pd.read_sql(query, conn)

    return jsonify(df.to_dict(orient='records'))

# =========================================
# RUN SERVER
# =========================================
if __name__ == '__main__':
    app.run(debug=True)