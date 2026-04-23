/*
Quesition: What are the top skills based aon salary for my role?
*/

-- My Initial Solution

SELECT
    sd.skills as skill_name,
    AVG(jp.salary_year_avg) AS avg_salary
FROM job_postings_fact AS jp
LEFT JOIN 
    company_dim AS cd ON jp.company_id = cd.company_id
LEFT JOIN
    skills_job_dim AS sjd ON jp.job_id = sjd.job_id
LEFT JOIN
    skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE 
    jp.salary_year_avg IS NOT NULL
    AND jp.job_title_short = 'Data Engineer'
GROUP BY
    sd.skills
ORDER BY
    avg_salary DESC
LIMIT 5;


-- ===================================================================================

/*
What are the top skills based on salary?
- Look at the average salary associated with each skill for data analyst roles.
*/