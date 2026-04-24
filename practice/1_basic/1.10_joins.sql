/*
Problem 1:
Retrieve the list of job titles (job_title) and the corresponding company names (name) for all job positings that mention "Data Scientist" in the job title. Use the job_positings_fact and company_dim tables for this query.
*/
SELECT
	jp.job_title,
    cp.name AS company_name
FROM
	job_postings_fact AS jp
LEFT JOIN
	company_dim AS cp
    ON
    	jp.company_id = cp.company_id;


/*
Problem 2:
Fetch all job postings, including their job titles (job_title) and the names of hte skills required (skills), even if no skills are listed for a job. Ensure that the job is located in "New York" and offers "Health Insurance". USe the job_postings_fact, skils_job_dim, and skills_dim tables.
*/
SELECT
	jp.job_title,
--    jp.job_location,
--    jp.job_health_insurance,
    sk.skills
FROM
	job_postings_fact AS jp
LEFT JOIN
	skills_job_dim AS sj
    ON 
    	jp.job_id = sj.job_id
LEFT JOIN
	skills_dim AS sk 
    ON 
    	sj.skill_id = sk.skill_id
WHERE
	jp.job_location LIKE '%New York%'
    AND
    jp.job_health_insurance = TRUE;