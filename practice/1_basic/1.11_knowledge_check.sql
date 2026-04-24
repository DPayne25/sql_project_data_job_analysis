/*
Find the average salary and number of job postings for each skill for this:
Hint: Use LEFT JOIN to combine skills_dim, skills_job_dim, and job_postings_fact tables.
Why? Understand the demand and pay for skills
*/
SELECT
	sk.skills AS skill_name,
	COUNT(jp.job_id) AS number_of_job_postings,
	AVG(jp.salary_year_avg) AS average_salary_for_skill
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
	sk.skills IS NOT NULL
GROUP BY
	sk.skills;