/*
What are the top-paying jobs for my role?
*/

-- My Initial Solution

SELECT
    cd.name AS company_name,
    jp.job_title_short,
    CASE  
        WHEN jp.job_location IS NULL THEN 'Remote'
        ELSE jp.job_location
    END AS job_location,
    jp.salary_year_avg
FROM job_postings_fact AS jp
LEFT JOIN 
    company_dim AS cd ON jp.company_id = cd.company_id
WHERE
    jp.job_title_short = 'Data Engineer'
    AND
    jp.salary_year_avg IS NOT NULL
ORDER BY
    jp.salary_year_avg DESC
LIMIT 10;

-- ==============================================================================

-- Guided solution

/*
Question: What are the top-paying jobs for my role?
- Identify the top 10 highest-paying Data Analyst roles that are available remotely.
- Focuses on job postings with specified salaries (remove nulls).
- Why? Highlight the top-paying opportunities for Data Analysts, offering insights into employment.
*/

SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst'
    AND
    job_location = 'Anywhere'
    AND
    salary_year_avg IS NOT NULL
ORDER BY    
    salary_year_avg DESC
LIMIT 10;


-- ==============================================================================

-- My Solution After Review

SELECT
    cd.name AS company_name,
    jp.job_title_short,
    jp.job_id,
    CASE  
        WHEN jp.job_location = 'Anywhere' THEN 'Remote' -- NULL in job_location does not imply 'Remote' 
        ELSE jp.job_location
    END AS job_location,
    jp.job_schedule_type,
    CONCAT('$', jp.salary_year_avg) AS avg_salary -- Mere Mortals
FROM job_postings_fact AS jp
LEFT JOIN 
    company_dim AS cd ON jp.company_id = cd.company_id
WHERE
    jp.job_title_short = 'Data Engineer'
    AND
    jp.salary_year_avg IS NOT NULL
--    AND 
--    jp.job_location = 'Anywhere' -- Focuses on remote jobs only
    AND
    jp.job_location IS NOT NULL
ORDER BY
    jp.salary_year_avg DESC
LIMIT 10;