USE DATABASE linkedin;
USE SCHEMA raw;

COPY INTO raw_job_postings
FROM @linkedin_stage/job_postings.csv
FILE_FORMAT = (FORMAT_NAME = csv_ff);

COPY INTO raw_benefits
FROM @linkedin_stage/benefits.csv
FILE_FORMAT = (FORMAT_NAME = csv_ff);

COPY INTO raw_employee_counts
FROM @linkedin_stage/employee_counts.csv
FILE_FORMAT = (FORMAT_NAME = csv_ff);

COPY INTO raw_job_skills
FROM @linkedin_stage/job_skills.csv
FILE_FORMAT = (FORMAT_NAME = csv_ff);

COPY INTO raw_companies_json
FROM @linkedin_stage/companies.json
FILE_FORMAT = (FORMAT_NAME = json_ff);

COPY INTO raw_company_industries_json
FROM @linkedin_stage/company_industries.json
FILE_FORMAT = (FORMAT_NAME = json_ff);

COPY INTO raw_company_specialities_json
FROM @linkedin_stage/company_specialities.json
FILE_FORMAT = (FORMAT_NAME = json_ff);

COPY INTO raw_job_industries_json
FROM @linkedin_stage/job_industries.json
FILE_FORMAT = (FORMAT_NAME = json_ff);