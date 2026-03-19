USE DATABASE linkedin;
USE SCHEMA mart;


CREATE OR REPLACE TABLE linkedin.mart.companies AS
SELECT
    value:company_id::STRING AS company_id,
    value:name::STRING AS name,
    value:description::STRING AS description,
    value:company_size::NUMBER AS company_size,
    value:state::STRING AS state,
    value:country::STRING AS country,
    value:city::STRING AS city,
    value:zip_code::STRING AS zip_code,
    value:address::STRING AS address,
    value:url::STRING AS url
FROM linkedin.raw.raw_companies_json,
LATERAL FLATTEN(input => src);


CREATE OR REPLACE TABLE job_postings AS
SELECT
    job_id,
    company_name,
    title,
    description,
    max_salary,
    med_salary,
    min_salary,
    pay_period,
    formatted_work_type,
    location,
    applies,
    TRY_TO_TIMESTAMP_NTZ(original_listed_time) AS original_listed_time,
    views,
    formatted_experience_level,
    TRY_TO_TIMESTAMP_NTZ(listed_time) AS listed_time,
    currency,
    compensation_type
FROM linkedin.raw.raw_job_postings;

CREATE OR REPLACE TABLE linkedin.mart.job_industries AS
SELECT
    value:job_id::STRING AS job_id,
    value:industry_id::STRING AS industry_id
FROM linkedin.raw.raw_job_industries_json,
LATERAL FLATTEN(input => src);

CREATE OR REPLACE VIEW vw_jobs AS
SELECT
    j.*,
    ji.industry_id,
    c.company_size
FROM job_postings j
LEFT JOIN job_industries ji ON j.job_id = ji.job_id
LEFT JOIN companies c ON LOWER(j.company_name) = LOWER(c.name);

CREATE OR REPLACE VIEW vw_jobs_salary AS
SELECT *,
    CASE
        WHEN pay_period = 'YEARLY' THEN med_salary
        WHEN pay_period = 'MONTHLY' THEN med_salary * 12
        WHEN pay_period = 'HOURLY' THEN med_salary * 35 * 52
        ELSE NULL
    END AS annual_salary
FROM vw_jobs;

CREATE OR REPLACE VIEW vw_jobs_final AS
SELECT *,
    CASE
        WHEN LOWER(formatted_work_type) LIKE '%full%' THEN 'Temps plein'
        WHEN LOWER(formatted_work_type) LIKE '%part%' THEN 'Temps partiel'
        ELSE 'Autre'
    END AS employment_type
FROM vw_jobs_salary;


select * from companies;