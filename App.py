import streamlit as st
import altair as alt
from snowflake.snowpark.context import get_active_session

session = get_active_session()

st.title("Analyse LinkedIn Jobs")

menu = st.selectbox("Analyse", [
    "Titres",
    "Salaires",
    "Taille entreprise",
    "Industrie",
    "Type emploi"
])

if menu == "Titres":
    df = session.sql("""
    SELECT industry_id, title, COUNT(*) nb
    FROM linkedin.mart.vw_jobs_final
    GROUP BY industry_id, title
    """).to_pandas()

    st.bar_chart(df.set_index("TITLE")["NB"])

elif menu == "Salaires":
    df = session.sql("""
    SELECT title, annual_salary
    FROM linkedin.mart.vw_jobs_final
    WHERE annual_salary IS NOT NULL
    LIMIT 20
    """).to_pandas()

    st.bar_chart(df.set_index("TITLE")["ANNUAL_SALARY"])

elif menu == "Taille entreprise":
    df = session.sql("""
    SELECT company_size, COUNT(*) nb
    FROM linkedin.mart.vw_jobs_final
    GROUP BY company_size
    """).to_pandas()

    st.bar_chart(df.set_index("COMPANY_SIZE")["NB"])

elif menu == "Industrie":
    df = session.sql("""
    SELECT industry_id, COUNT(*) nb
    FROM linkedin.mart.vw_jobs_final
    GROUP BY industry_id
    """).to_pandas()

    st.bar_chart(df.set_index("INDUSTRY_ID")["NB"])

elif menu == "Type emploi":
    df = session.sql("""
    SELECT employment_type, COUNT(*) nb
    FROM linkedin.mart.vw_jobs_final
    GROUP BY employment_type
    """).to_pandas()

    st.bar_chart(df.set_index("EMPLOYMENT_TYPE")["NB"])