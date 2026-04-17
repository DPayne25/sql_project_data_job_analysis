-- Get jobs and companies from January

SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    january_jobs

UNION ALL
SELECT
    job_title_short,
    company_id,
    job_location
FROM
    february_jobs

UNION All
SELECT
    job_title_short,
    company_id,
    job_location
FROM
    march_jobs;