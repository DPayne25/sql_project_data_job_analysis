/*
What are the skills required for these top-paying roles?
*/

-- My Initial Solution

WITH top_job_ids AS (
    SELECT
        jp.job_id
    FROM 
        job_postings_fact AS jp
    LEFT JOIN 
        company_dim AS cd ON jp.company_id = cd.company_id
    WHERE
        jp.job_title_short = 'Data Engineer'
        AND
        jp.salary_year_avg IS NOT NULL
    --    AND 
    --    jp.job_location = 'Anywhere' -- Focuses on remote jobs only
        AND
        jp.job_location IS NOT NULL
    ORDER BY
        jp.salary_year_avg DESC
    LIMIT 10
)
SELECT
    DISTINCT sd.skills AS skill_name_top_10_jobs 
FROM job_postings_fact AS jp
LEFT JOIN 
    company_dim AS cd ON jp.company_id = cd.company_id
LEFT JOIN
    skills_job_dim AS sjd ON jp.job_id = sjd.job_id
LEFT JOIN
    skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE
    jp.job_title_short = 'Data Engineer'
    AND jp.salary_year_avg IS NOT NULL
--    AND 
--    jp.job_location = 'Anywhere' -- Focuses on remote jobs only
    AND 
    jp.job_location IS NOT NULL
    AND 
    jp.job_id IN (SELECT job_id FROM top_job_ids);

-- ===================================================================================

-- Guided solution

/*
Question: What skills are required for the top_paying data analyst roles?
- Use the top 10 highest-paying Data Analyst jobs from first query
- Add the specific skills required for these roles
- Why? It provides a detailed look a t which high-paying jobs demand certain skills, helping job seekers understand which skills to develop that align with top salaries.
*/

WITH top_paying_jobs AS (
    SELECT
        jp.job_id,
        jp.job_title,
        jp.salary_year_avg,
        name AS company_name
    FROM 
        job_postings_fact AS jp
    LEFT JOIN 
        company_dim AS cd ON jp.company_id = cd.company_id
    WHERE
        jp.job_title_short = 'Data Engineer'
        AND
        jp.salary_year_avg IS NOT NULL
    --    AND 
    --    jp.job_location = 'Anywhere' -- Focuses on remote jobs only
        AND
        jp.job_location IS NOT NULL
    ORDER BY
        jp.salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;


/*
Analysis and Insights:

# Data Engineering Skills Analysis — 2023 Top-Paying Roles

> Analysis of skill requirements across the 10 highest-paying data engineering job postings found in 2023, with salaries ranging from **$375,000 to $525,000**.

---

## Summary

|Metric|Value|
|---|---|
|Job postings analyzed|10|
|Unique skills identified|23|
|Total skill mentions|38|
|Most in-demand skill|Python (7 postings, 70%)|
|Salary range|$375,000 – $525,000|

---


![[top 10 data engineer insight image.png]]

## Skill frequency across postings


**Python dominates.** It appears in 7 of 10 postings (70%) and is the only listed skill in two of the highest-paying roles, suggesting that deep Python expertise alone can command $400–525k at senior levels.

**Java and AWS tie for second**, each appearing in 3 postings. Both are associated with large-scale data platform work (Netflix, Capital One, Chenega) rather than quant or finance roles.

**SQL, Scala, Spark, Excel, and Databricks** each appear in exactly 2 postings — a second tier of widely valued but not universal skills.

---

## Skill category breakdown


- **Core / Language (19 mentions)** — Python, Java, SQL, Scala, C++, NoSQL, Node. Language skills account for roughly half of all mentions.
- **Cloud / Infra (14 mentions)** — AWS, Spark, Databricks, Azure, Kafka, Airflow, Docker, BigQuery, Redshift, PySpark. The long tail of cloud-native tooling is extensive.
- **Other (4 mentions)** — Excel, Git, Linux, Flow.
- **Viz / BI (2 mentions)** — Tableau and Looker, concentrated in a single Director-level role.

---

## Salary vs. skill breadth



There is **no positive correlation** between the number of required skills and salary. The highest-paying role ($525k, Durlston Partners) lists only 2 skills: Python and C++. The TD Bank VP role lists 10 skills yet pays $375k — the same floor as most other postings. This suggests that seniority and specialization drive compensation more than multi-tool breadth.

---

## Skills by role

|Role|Company|Salary|Skills|
|---|---|---|---|
|Data Engineer – up to $600k|Durlston Partners|$525,000|python, c++|
|Data Engineer (L4) – Games|Netflix|$450,000|sql, python, scala, java, aws, spark, excel|
|Hybrid – Data Engineer|Durlston Partners|$425,000|python|
|Data Engineer – up to $500k|Durlston Partners|$400,000|python|
|VP, Data Engineer Epoch|TD Bank|$375,000|sql, python, nosql, azure, databricks, spark, pyspark, kafka, git, flow|
|Data Engineer|Chenega Corporation|$375,000|python, java, aws, airflow, linux, docker|
|Data Engineer|Algo Capital Group|$375,000|excel|
|Dir. of Eng., Data Platform|Ripple|$375,000|databricks, bigquery, redshift|
|Director of Data Engineering|Lennar|$375,000|tableau, looker|
|Distinguished Data Engineer|Capital One|$375,000|python, scala, java, aws, node|

---

## Key takeaways

1. **Python is non-negotiable.** Absent from only 3 postings, it is the closest thing to a universal requirement in top-paying DE roles.
2. **Cloud infrastructure is fragmented.** No single cloud tool reaches even 30% penetration — AWS leads but employers clearly use a wide variety of platforms.
3. **Specialization pays more than breadth.** The highest salaries went to roles with lean, focused skill profiles (Python + C++), not those with the longest requirements list.
4. **BI tools are leadership-tier only.** Tableau and Looker only appear in a Director-level role, not individual-contributor postings.
5. **JVM languages matter at scale.** Java and Scala cluster around companies known for large-scale data infrastructure (Netflix, Capital One), pointing to a distinct platform- engineering track within data engineering.

*/