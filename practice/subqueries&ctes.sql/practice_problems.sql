/*
Question 1:
Identify the top 5 skills  that are most frequently mentioned in job postings. Use a subquery to find the skill IDs with the highest counts in the `skill_job_dim` table and then join this result with the `skills_dim` table to get the skill names.
*/
SELECT
    sd.skills,
    sc.skill_count
FROM skills_dim AS sd
INNER JOIN (
    SELECT
        skill_id,
        COUNT(*) AS skill_count
    FROM skills_job_dim
    GROUP BY skill_id
) AS sc ON sd.skill_id = sc.skill_id
ORDER BY sc.skill_count DESC
LIMIT 5;

/*
Question 2:
Determine the size category ('Small', 'Medium', or 'Large') for each company by first identifying the number of job postings they have. Use a subquery to calculate the total job postings per company. A company is considered 'Small' if it has less than 10 job postings, 'Medium' if the number of job postings is between 10 and 50, and 'Large' if it has more than 50 job postings. Implement a subquery to aggregate job counts per company before classifying them based on size.
*/

SELECT
    cd.name,
    CASE
        WHEN job_count < 10 THEN 'Small'
        WHEN job_count BETWEEN 10 AND 50 THEN 'Medium'
        ELSE 'Large'
    END AS company_size
FROM company_dim AS cd
LEFT JOIN (
    SELECT 
        job_postings_fact.company_id,
        COUNT(*) AS job_count
    FROM job_postings_fact
    GROUP BY job_postings_fact.company_id
) AS job_counts ON cd.company_id = job_counts.company_id
ORDER BY
    company_size;