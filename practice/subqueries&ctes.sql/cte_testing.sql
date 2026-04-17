/*
Find the companies that have the most job openings.
- Get the total number of job postings per company id (job_postings_fact)
- Return the total number of jobs with the company name (company_dim)
*/

WITH company_job_count AS (
    SELECT
        company_id,
        COUNT(*) AS cnt
    FROM   
        job_postings_fact AS jp
    GROUP BY
        company_id
)

SELECT 
    cd.name,
    company_job_count.cnt
FROM
    company_dim AS cd
LEFT JOIN company_job_count ON company_job_count.company_id = cd.company_id
WHERE
    company_job_count.job_title_short = 'Data Analyst'
ORDER BY
    cd.name;