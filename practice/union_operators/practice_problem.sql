/*
- Get the corresponding skill and skill type for each job posting in q1
- Includes those without any skills, too
- Why? Look at the skills and hte type for each job in the first quarter that has a salary > $70,000
*/

SELECT 
    skills.skills,
    skills.skill_type,
    skills.salary_hour_avg
FROM skills_dim AS skills
INNER JOIN skills_job_dim AS skills_to_job ON skills_to_job.skill_id = skills.skill_id
UNION ALL
SELECT

FROM job_postings_fact AS jp
WHERE
    jp.salary_year_avg > 70000
    AND
    EXTRACT(QUARTER FROM jp.job_posted_date) = 1


SELECT * FROM skills_dim;