/*
Problem 1
Write a query to find the average salary both yearly (`salary_year_avg`) and hourly (`salary_hour_avg`) for job postings that were posted after June 1, 2023. Group the results by job schedule type.
*/
SELECT
    jp.job_schedule_type,
    AVG(jp.salary_year_avg) AS avg_salary_year,
    AVG(jp.salary_hour_avg) AS avg_salary_hour
FROM
    job_postings_fact AS jp
WHERE
    jp.job_posted_date > '2023-06-01'
    AND 
    jp.job_schedule_type IS NOT NULL
    AND ( -- Alternate method used is cleaner
        salary_year_avg IS NOT NULL
        OR 
        salary_hour_avg IS NOT NULL
    )
GROUP BY
    jp.job_schedule_type
/*
Example of using having instead. Have to rewrite aggregate function explicitly
HAVING
    AVG(salary_year_avg) IS NOT NULL
    OR 
    AVG(salary_hour_avg) IS NOT NULL
*/
    ;


/*
Problem 2
Write a query to count the number of job postings for the each month in 2023, adjusting the `job_posted_date` to be in 'America/New_York' time zone before extracting (hint) the month. Assume the `job_posted_date` is stored in UTC. Group by and order by the month.
*/
SELECT
    COUNT(jp.job_id) AS job_count,
    EXTRACT(MONTH FROM jp.job_posted_date AT TIME ZONE 'America/New_York') AS month,
    EXTRACT(YEAR FROM jp.job_posted_date) AS year
FROM
    job_postings_fact AS jp
WHERE
    EXTRACT(YEAR FROM jp.job_posted_date) = 2023
GROUP BY
    month,
    year
-- HAVING not needed `EXTRACT` is not an aggregation
ORDER BY
    month;

/*
Problem 3
Write a query to find companies (include company name) that have posted jobs offering health insurance, where these postings were made in the second quarter of 2023. Use date extradction to filter by quarter.
*/

SELECT
    cd.name AS company_name,
    jp.job_posted_date AS job_date
FROM
    job_postings_fact AS jp
LEFT JOIN 
    company_dim AS cd
    ON jp.company_id = cd.company_id
WHERE
    jp.job_health_insurance = true
    AND
    EXTRACT(YEAR FROM jp.job_posted_date) = 2023
    AND
    EXTRACT(QUARTER FROM jp.job_posted_date) = 2;



/*
ALTER TABLE job_postings_fact
ALTER COLUMN job_posted_date TYPE TIMESTAMP;
*/