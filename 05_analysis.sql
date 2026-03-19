
USE DATABASE linkedin;
USE SCHEMA mart;
-- Top 10 titres
SELECT industry_id, title, COUNT(*) AS nb
FROM mart.vw_jobs_final
GROUP BY industry_id, title
QUALIFY ROW_NUMBER() OVER (PARTITION BY industry_id ORDER BY COUNT(*) DESC) <= 10;

-- Top salaires
SELECT industry_id, title, annual_salary
FROM mart.vw_jobs_final
QUALIFY ROW_NUMBER() OVER (PARTITION BY industry_id ORDER BY annual_salary DESC) <= 10;

-- Répartition taille
SELECT company_size, COUNT(*) AS nb
FROM mart.vw_jobs_final
GROUP BY company_size;

-- Répartition industrie
SELECT industry_id, COUNT(*) AS nb
FROM mart.vw_jobs_final
GROUP BY industry_id;

-- Répartition type
SELECT employment_type, COUNT(*) AS nb
FROM mart.vw_jobs_final
GROUP BY employment_type;