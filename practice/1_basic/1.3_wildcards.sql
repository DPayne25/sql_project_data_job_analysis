/*
Problem 1:
In the company_dim table find all company names that include 'Tech' immediately followed by any single character. 
Return the name column.
*/
SELECT name
FROM
	company_dim
WHERE
	name LIKE '%Tech_';


/*
Problem 2:
Find all job positings in the job_postings_fact table where the
job_title is exactly "Engineer" and on character followed after the term. 
Get the job_id, job_title, and job_posted_date.
*/
SELECT
	job_id,
	job_title,
    job_posted_date
FROM
	job_postings_fact
WHERE
	job_title LIKE 'Engineer';