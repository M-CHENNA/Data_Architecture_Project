USE DATABASE linkedin;
USE SCHEMA raw;

CREATE OR REPLACE TABLE raw_job_postings (
    job_id STRING,
    company_name STRING,
    title STRING,
    description STRING,
    max_salary FLOAT,
    med_salary FLOAT,
    min_salary FLOAT,
    pay_period STRING,
    formatted_work_type STRING,
    location STRING,
    applies NUMBER,
    original_listed_time STRING,
    remote_allowed STRING,
    views NUMBER,
    job_posting_url STRING,
    application_url STRING,
    application_type STRING,
    expiry STRING,
    closed_time STRING,
    formatted_experience_level STRING,
    skills_desc STRING,
    listed_time STRING,
    posting_domain STRING,
    sponsored STRING,
    work_type STRING,
    currency STRING,
    compensation_type STRING
);

CREATE OR REPLACE TABLE raw_benefits (
    job_id STRING,
    inferred STRING,
    type STRING
);

CREATE OR REPLACE TABLE raw_employee_counts (
    company_id STRING,
    employee_count NUMBER,
    follower_count NUMBER,
    time_recorded STRING
);

CREATE OR REPLACE TABLE raw_job_skills (
    job_id STRING,
    skill_abr STRING
);

CREATE OR REPLACE TABLE raw_companies_json (src VARIANT);
CREATE OR REPLACE TABLE raw_company_industries_json (src VARIANT);
CREATE OR REPLACE TABLE raw_company_specialities_json (src VARIANT);
CREATE OR REPLACE TABLE raw_job_industries_json (src VARIANT);