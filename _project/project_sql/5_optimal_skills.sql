/*
What are the most optimal skills to learn?
    - Optimal: High Demand AND High Paying
*/

-- My Initial Solution

SELECT
    sd.skills AS skill_name,
    COUNT(jp.job_id) AS job_count,
    CONCAT('$', ROUND(AVG(jp.salary_year_avg), 2)) AS avg_salary
FROM job_postings_fact AS jp
LEFT JOIN 
    company_dim AS cd ON jp.company_id = cd.company_id
LEFT JOIN
    skills_job_dim AS sjd ON jp.job_id = sjd.job_id
LEFT JOIN
    skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE
    jp.job_title_short = 'Data Engineer'
    AND
    jp.salary_year_avg IS NOT NULL
GROUP BY
    sd.skills
ORDER BY
    job_count DESC,
    avg_salary DESC -- becomes irrelevant without CTE. Just orders by job_count.
LIMIT 25;

-- ===================================================================================

/*
What are the most optimal skills to learn (aka it's in high demand and high paying skill)?
- Identify skills in high demand and associate wit high average salaries for Data Engineer roles
- Concentrate on remote positions with specified salaries
-Why? Targets skills that offer job security (high demand) and financial benefits (high salaries),
    offering strategic insights for career development in data engineering
*/

WITH skills_demand AS (
    SELECT
        sd.skill_id,
        sd.skills,
        COUNT(sjd.job_id) AS demand_count
    FROM job_postings_fact AS jp
    INNER JOIN skills_job_dim AS sjd ON jp.job_id = sjd.job_id
    INNER JOIN skills_dim AS sd ON sjd.skill_id = sd.skill_id
    WHERE
        job_title_short = 'Data Engineer'
        AND
        salary_hour_avg IS NOT NULL
        AND
        job_work_from_home = TRUE
    GROUP BY sd.skill_id
), average_salary AS (
    SELECT
        sjd.skill_id,
        ROUND(AVG(jp.salary_year_avg), 0) AS avg_salary
    FROM job_postings_fact AS jp
    INNER JOIN skills_job_dim AS sjd ON jp.job_id = sjd.job_id
    INNER JOIN skills_dim AS sd ON sjd.skill_id = sd.skill_id
    WHERE
        job_title_short = 'Data Engineer'
        AND
        salary_year_avg IS NOT NULL
        -- AND job_work_from_home = TRUE
    GROUP BY
        sjd.skill_id
)
SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
FROM skills_demand
INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
ORDER BY
    demand_count DESC,
    avg_salary DESC
LIMIT 25;