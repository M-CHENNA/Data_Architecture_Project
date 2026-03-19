# 🚀 LinkedIn Job Offers Analysis with Snowflake

<p align="center">
  Data Engineering Project · Snowflake · SQL · Streamlit
</p>

---

## 📌 Project Overview

This project focuses on analyzing LinkedIn job postings using **Snowflake** as the data warehouse and **Streamlit** for visualization.

The goal is to build a complete data pipeline:
> **Data Ingestion → Transformation → Analysis → Visualization**

The dataset includes multiple CSV and JSON files containing information about:
- Job postings  
- Companies  
- Industries  
- Skills  
- Employee statistics  

---

## 🏗️ Architecture

```text
S3 Bucket (CSV / JSON)
        ↓
Snowflake External Stage
        ↓
RAW Schema (raw data)
        ↓
MART Schema (cleaned data)
        ↓
SQL Analytics
        ↓
Streamlit Dashboard

📁 Project Structure
MBAESG_EVALUATION_ARCHITECTURE_BIGDATA/
│
├── sql/
│   ├── 01_setup.sql
│   ├── 02_tables_raw.sql
│   ├── 03_copy.sql
│   ├── 04_transform.sql
│   ├── 05_analysis.sql
│
├── streamlit/
│   └── app.py
│
└── README.md

## ⚙️ Data Pipeline

### 1. Environment Setup

- Created Snowflake database: `linkedin`
- Created schemas: `raw` and `mart`
- Configured warehouse
- Created external stage connected to S3

---

### 2. Data Ingestion

Data is loaded from S3 using:

```sql
COPY INTO table_name FROM @stage;

CSV files → loaded into structured tables

JSON files → loaded into VARIANT columns

3. Data Transformation

Data is transformed from the RAW layer to the MART layer.

Main transformations:

Data cleaning

Type conversion (dates, booleans, numbers)

Salary normalization

Table joins

🔍 Handling JSON Data

One of the main challenges was handling JSON files.

Issues encountered:

JSON stored as ARRAY or OBJECT

Tables created but returning empty results

Example problem:
SELECT src:company_id FROM raw_companies_json;

Solution:
SELECT value:company_id
FROM raw_companies_json,
LATERAL FLATTEN(input => src);

📊 Analysis

The following analyses were performed:

🔝 Top Job Titles by Industry

Identifies the most common roles in each sector.

💰 Top Paying Jobs

Ranks jobs based on estimated annual salary.

🏢 Company Size Distribution

Analyzes job postings by company size.

🌐 Industry Distribution

Shows which industries have the most job offers.

⏱️ Employment Type Distribution

Breakdown of:

Full-time

Part-time

Internship

Contract

📈 Visualization

A Streamlit application was developed directly in Snowflake:

Interactive charts

Dynamic filtering

Data exploration tables

⚠️ Challenges

Handling semi-structured JSON data

Empty tables due to incorrect JSON parsing

Inconsistent salary formats (hourly, monthly, yearly)

Imperfect joins between company names

✅ Solutions

Used TYPEOF() to inspect JSON structure

Applied LATERAL FLATTEN() when needed

Standardized salaries to annual format

Cleaned text fields using LOWER() and TRIM()

🚧 Limitations

Company matching based on names is approximate

Some missing or incomplete data

Industry IDs not fully documented

🛠️ Technologies Used

Snowflake

SQL

Python

Streamlit

📌 Conclusion

This project demonstrates:

Handling of structured and semi-structured data

Building a complete data pipeline in Snowflake

Performing analytical queries

Creating an interactive data application
