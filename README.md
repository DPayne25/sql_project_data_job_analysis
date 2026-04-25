# Introduction

This project is a structured SQL analysis of real-world job posting data, built by following Luke Barousse's course [SQL for Data Analytics - Learn SQL in 4 Hours](https://www.youtube.com/watch?v=7mz73uXD9DA). The dataset covers job listings across the data industry, with a focus here on Data Engineer roles.

The five queries in this project answer practical questions:
1. What are the top-paying roles?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

Find queries here: [project_sql_folder](./project_sql)

![sql_job_analysis](./_project/project_sql/exports/sql_job_analysis.gif)

This project serves as a demonstration of core SQL competency, including joins, aggregations, CTEs, and subqueries applied to a realistic dataset.

```mermaid
flowchart LR
    A[📁 Raw CSV Files Job Postings Dataset] -->|copy via PSQL| B[(PostgreSQL Database)]
    B --> C[Schema]
    C --> D[SQL Analysis]
    D --> E[Exported Result Sets]
    E -->|Claude Code| F[📊 Charts & Visuals]
    F --> G[📄 GitHub README]
```

# Tools I Used

**SQL** — the primary language used for all querying, aggregation, and analysis in this project.

**PostgreSQL** — the relational database system used to store and query the job postings dataset.

**pgAdmin** — the GUI client for PostgreSQL used to write, run, and validate queries against the database.

**Visual Studio Code** — the editor used to write and organize the SQL files throughout the project.

**Git & GitHub** — version control for tracking changes and hosting the project repository.

**sqliteviz** — used to visualize query output exported from PostgreSQL, producing charts from the result sets.

**Claude Code** - used for chart visualization and conclusion writing.

# The Analysis

### 1. What are the top-paying roles?

[1_top_paying_jobs.sql](./_project/project_sql/1_top_paying_jobs.sql)

Joins job postings to the company dimension, filters to Data Engineer roles with non-null salaries and locations, maps `'Anywhere'` to `'Remote'`, and returns the top 10 by average annual salary descending.

```sql
SELECT
    cd.name AS company_name,
    jp.job_title_short,
    jp.job_id,
    CASE  
        WHEN jp.job_location = 'Anywhere' THEN 'Remote'
        ELSE jp.job_location
    END AS job_location,
    jp.job_schedule_type,
    CONCAT('$', jp.salary_year_avg) AS avg_salary
FROM job_postings_fact AS jp
LEFT JOIN 
    company_dim AS cd ON jp.company_id = cd.company_id
WHERE
    jp.job_title_short = 'Data Engineer'
    AND
    jp.salary_year_avg IS NOT NULL
    AND
    jp.job_location IS NOT NULL
ORDER BY
    jp.salary_year_avg DESC
LIMIT 10;
```

![PQ1_Chart](./_project/project_sql/exports/PQ1_Charts.png)

---

### 2. What skills are required for these top-paying jobs?

[2_top_paying_job_skills.sql](./_project/project_sql/2_top_paying_job_skills.sql)

Uses a CTE to isolate the top 10 highest-paying Data Engineer postings, then joins through the skills bridge table to return every skill associated with those roles, ordered by salary descending.

```sql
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
```

![PQ2_Chart](./_project/project_sql/exports/PQ2_chart.png)

---

### 3. What skills are most in demand?

[3_top_demanded_skills.sql](./_project/project_sql/3_top_demanded_skills.sql)

Joins job postings through the skills bridge table, filters to Data Engineer roles, groups by skill name, and counts the number of postings listing each skill. Returns the top 5 by count.

```sql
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
```

![PQ3_Chart](./_project/project_sql/exports/PQ3_Charts.png)

---

### 4. Which skills are associated with higher salaries?

[4_top_paying_skills.sql](./_project/project_sql/4_top_paying_skills.sql)

Groups all Data Engineer postings with known salaries by skill, computes the average annual salary for each skill, and returns the top 25 ordered by average salary descending.

```sql
SELECT
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Engineer'
    AND
    salary_year_avg IS NOT NULL
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;
```

![PQ4_Chart](./_project/project_sql/exports/exports/PQ4_Charts.png)

---

### 5. What are the most optimal skills to learn?

[5_optimal_skills.sql](./_project/project_sql/5_optimal_skills.sql)

Two CTEs run in parallel: one counts demand (job postings per skill for remote Data Engineer roles), the other computes average salary per skill across all Data Engineer roles with known salaries. They are joined on `skill_id` to surface skills that rank highly on both dimensions, ordered by demand then salary.

```sql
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
```

![PQ5_Chart](./_project/project_sql/exports/PQ5_Charts.png)

# What I Learned

**Topics:**

- `SELECT` fundamentals: `DISTINCT`, `WHERE`, `ORDER BY`, `LIMIT`
- Filtering: comparison operators, `IN`, `LIKE` wildcards, `NOT`, `IS NULL` / `IS NOT NULL`
- Aliases with `AS`
- Arithmetic operations on columns
- Aggregation: `SUM`, `COUNT`, `AVG` with `GROUP BY` and `HAVING`
- `JOIN` types: `LEFT JOIN` and `INNER JOIN` across multi-table schemas
- SQL order of execution vs. order of writing
- Date handling: type casting with `::DATE`, `AT TIME ZONE`, and `EXTRACT`
- `CASE` expressions for conditional column output
- Subqueries in `SELECT`, `FROM`, and `WHERE` clauses
- Common Table Expressions (CTEs) with `WITH`
- `UNION` and `UNION ALL` for combining result sets
- Table DDL: `CREATE TABLE`, `INSERT INTO`, `ALTER TABLE` (`ADD`, `RENAME COLUMN`, `ALTER COLUMN`, `DROP COLUMN`), `DROP TABLE`, `UPDATE`
- PostgreSQL data types and index creation
- Loading CSV data via `\copy` through the PSQL tool

**Epiphanies:**

- `NULL` in `job_location` does not mean remote. The dataset uses the string `'Anywhere'` for remote roles. Mapping `NULL` to `'Remote'` in the initial solution was wrong and corrected after reviewing the data.
- Secondary `ORDER BY` on an aggregated column is irrelevant without a CTE. In PQ5's initial solution, `ORDER BY job_count DESC, avg_salary DESC` effectively only sorted by `job_count` because `avg_salary` had no independent pre-computed value to resolve ties against. The CTE version fixes this by materializing each aggregate separately before joining.
- Skill breadth does not correlate with compensation. The highest-paying Data Engineer posting in the dataset ($525k, Durlston Partners) listed only two skills: Python and C++. The role with the most required skills (TD Bank VP at 10 skills) sat at the salary floor of $375k.
- `COPY` in pgAdmin requires server-side file access and will fail with a permission error on a local machine. `\copy` via the PSQL tool reads from the client side and bypasses this.

# Conclusion

The analysis confirmed that Data Engineering skews toward specialization over breadth. The highest-paying roles in the dataset were held by people with lean, focused skill profiles — not the longest requirements lists. That finding is consistent with the kind of work already represented in my other projects: pipeline construction, data validation, and structured ingestion, built on SQL, Python, and Rust rather than spread across BI tools.

The clearest gap the data identified is cloud infrastructure. AWS was the most common cloud platform across top-paying roles, followed by Azure and Databricks. None of my current projects run on a managed cloud platform. My existing pipelines (CIE, Risk Engine, PURE) run on a home server — a headless Debian machine I administer and SSH into remotely — so the infrastructure knowledge is there. The practical next step is deploying one of those pipelines to AWS, which closes the gap the market data identifies without requiring a change in what I'm already building.

SQL and PostgreSQL are confirmed as baseline requirements across the field. This project demonstrates both at a functional level and provides a foundation to build from as the work moves toward cloud-hosted databases and larger-scale ingestion pipelines.
