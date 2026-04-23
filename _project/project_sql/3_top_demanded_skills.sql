/*
What are the most in-demand skills for my role?
*/

-- My Initial Solution


SELECT
    sd.skills as skill_name,
    COUNT(jp.job_id) AS job_count
FROM job_postings_fact AS jp
LEFT JOIN 
    company_dim AS cd ON jp.company_id = cd.company_id
LEFT JOIN
    skills_job_dim AS sjd ON jp.job_id = sjd.job_id
LEFT JOIN
    skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE
    jp.job_title_short = 'Data Engineer'
GROUP BY
    sd.skills
ORDER BY
    job_count DESC
LIMIT 10;



-- ===============================================================================

-- Guided solution

/*
Question: WHAT are the most in-demand skillls for data analysts?
- Join job postings to inner join table similar to query 2
- Identify the top 5 in-demand skills for a data analyst.
- Focus on all job postings.
- Why? Retrieves the top 5 skills with the highest demand in the job market,
    providing insights into the most valuable skills for job seekers.
*/

SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact AS jp
INNER JOIN skills_job_dim ON jp.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5;



SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact AS jp
INNER JOIN skills_job_dim ON jp.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE jp.job_title_short = 'Data Engineer'
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5;
