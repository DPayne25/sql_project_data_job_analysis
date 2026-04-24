/*
Problem 1:
We're going to check that all skills that do not have a category assigned  to it. This can be useful for validating the data. So, get all skills from the skill_dim table that don't have a type classification assigned to them. Return the skill_id and skills.
*/
SELECT 
	skill_id,
    skills,
FROM 
	skills_dim
WHERE
	skills_dim.type IS NOT NULL;

/*
Problem 2:
Identify all job postings that have neither an annual average salary (salary_year_avg) nor an hourly average salary (salary_hour_avg) in the job_postings_fact trabel. Return the job_id, job_title, salary_year_avg, salary_hour_avg. This can be useful to look at positings where there's no compensation.
*/
SELECT 
	jp.job_id,
    jp.job_title, 
    jp.salary_year_avg, 
    jp.salary_hour_avg
FROM
	job_postings_fact AS jp
WHERE 
	salary_year_avg IS NULL
    AND -- Meant for jobs with no compensation.
    salary_hour_avg IS NULL;
