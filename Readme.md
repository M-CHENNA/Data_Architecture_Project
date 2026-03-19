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
