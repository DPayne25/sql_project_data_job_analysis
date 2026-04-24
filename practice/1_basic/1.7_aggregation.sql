/*
Problem 1:
In the job_positings_fact table calculate the total sum of the average yearly salary (salary_year_avg) for all job positins thatr are marked as fully remote (job_work_from_home is TRUE) and divide it by the total count of the salar_year_avg. To get the total average yearly salary for fully remote jobs. Ensure to only include job positings where a yearly salary is specified (if salary_year_avg is not NULL).
*/
SELECT 
	(SUM(salary_year_avg) / COUNT(salary_year_avg)) AS avg_remote_jobs 
FROM 
	job_postings_fact
WHERE
	job_work_from_home = TRUE
	AND
	salary_year_avg IS NOT NULL;
    



/*
Problem 2:
In the job_positings_fact table count the total number of job positings that offer health insuranc. use the job_health_insurance column to determine if a job poisting offers health insurance (TRUE means it does offer health insurance).
*/
SELECT 
	COUNT(jp.job_health_insurance)
FROM
	job_postings_fact AS jp
WHERE
	jp.job_health_insurance = TRUE;



/*
Problem 3:
In the job_positngs_fact table count the number of job positings available for each country. Use the job_country column to group the job postings, and count the nubmer of job postings (job_id) within each country group.
*/

SELECT 
	jp.job_country,
    COUNT(jp.job_id)
FROM
	job_postings_fact AS jp
GROUP BY
	jp.job_country;