/*
Label new column as follows:
- 'Anywhere jobs as 'Remote'
- 'New York, NY' jobs as 'local'
- Otherwise 'Onsite'
*/

SELECT
    COUNT(job_id) AS number_of_jobs,
    CASE
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York, NY' THEN 'Local'
        ELSE 'Onsite'
    END AS location_category
FROM
    job_postings_fact AS jp
WHERE
    job_title_short LIKE 'Data Engineer'
GROUP BY 
    location_category;