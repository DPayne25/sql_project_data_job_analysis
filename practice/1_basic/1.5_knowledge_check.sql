/*
Look for non-senior data analyst or business analyst roles.
	Only get job title that include either 'Data' or 'Business'
	Also include Those with 'Analyst' in any part of the title
	Don't inlcude any job titles with 'Senior' followed by any character
Get the job title, location, and average yearly salary
*/ 
SELECT 
	jp.job_title,
    jp.job_location,
    jp.salary_year_avg
FROM 
	job_postings_fact AS jp
WHERE
  (jp.job_title  LIKE '%Data%' OR jp.job_title LIKE '%Buisness%') 
  AND
  (jp.job_title LIKE '%Analyst%') 
  AND
  jp.job_title NOT LIKE '%Senior%';