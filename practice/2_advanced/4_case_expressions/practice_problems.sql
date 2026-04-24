/*
Problem 1
I want to categorize the salaries from each job posting. To see if it fits in my desired salary range.
- Put salary into different buckets
- Define what's a high, standard, or low salary with our own conditions
- Why? It is easy to determine which job postings are worth looking at based on salary. Bucketing is a common practice in data analysis when viewing categories
- I only want to look at data engineer roles
- Order from highest to lowest salary
*/

SELECT
    AVG(jp.salary_year_avg)
FROM
    job_postings_fact AS jp;

SELECT
    AVG(jp.salary_year_avg)
FROM
    job_postings_fact AS jp
WHERE
    jp.job_title_short = 'Data Engineer';


SELECT
    jp.job_title_short,
    CASE
        WHEN jp.salary_year_avg < 120000 THEN 'Low'
        WHEN (jp.salary_year_avg >= 120000 AND jp.salary_year_avg < 150000) THEN 'Standard'
        ELSE 'High'
    END AS salary_buckets
FROM
    job_postings_fact AS jp
WHERE
    jp.job_title_short = 'Data Engineer'
ORDER BY
    jp.salary_year_avg DESC;


SELECT
    COUNT(jp.job_id),
    CASE
        WHEN jp.salary_year_avg < 120000 THEN 'Low'
        WHEN (jp.salary_year_avg >= 120000 AND jp.salary_year_avg < 150000) THEN 'Standard'
        ELSE 'High'
    END AS salary_buckets
FROM
    job_postings_fact AS jp
WHERE
    jp.job_title_short = 'Data Engineer'
GROUP BY   
    salary_buckets;