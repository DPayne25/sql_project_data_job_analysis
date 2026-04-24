/*
Problem 1: 
In the job_postings_fact table get the job_id, job_title_short, job_location, job_via, and salary_year_avg columns. 
Only return rows where the job location is in 'Tampa, FL'.
*/
SELECT 
	job_id,
    job_title_short,
    job_location,
    job_via,
    salary_year_avg
FROM 
	job_postings_fact
WHERE 
    job_location IN ('Tampa, FL');

 /*
Problem 2: 
In the job_postings_fact table get the job_id, job_title_short, job_location, job_via, and salary_year_avg columns. 
Only return 'Full-Time' jobs (hint: look at the job_shcedule_type column). 
*/   
SELECT
	job_id,
    job_title_short,
    job_location, 
    job_via,
--    job_postings_fact.job_schedule_type,
    salary_year_avg
FROM
	job_postings_fact
WHERE
	job_postings_fact.job_schedule_type LIKE '%Full-Time%';


/*
Problem 3: 
In the job_postings_fact table get the job_id, job_title_short, job_location, job_via, and salary_year_avg columns. 
Only look at jobs that are not 'Part-time' jobs (hint: look at the job_schedule_type column).
*/
SELECT
	job_id,
    job_title_short,
    job_location,
    job_via,
--   job_postings_fact.job_schedule_type,
    salary_year_avg

FROM
	job_postings_fact
WHERE NOT
	job_postings_fact.job_schedule_type LIKE '%Part-time%';


/*
Problem 4: 
In the job_postings_fact table get the job_id, job_title_short, job_location, job_via, and salary_year_avg columns. 
Only look at jobs that are not posted 'via LinkedIn'.
*/

SELECT
	job_id,
    job_title_short, 
    job_location,
    job_via,
	salary_year_avg
FROM
	job_postings_fact
WHERE
	job_via <> 'via LinkedIn';


/*
Problem 5: 
In the job_postings_fact table get the job_id, job_title_short, job_location, job_via, and salary_year_avg columns. 
Only get jobs that have an average yearly salary of $65,000 or greater.
*/
SELECT
	job_id,
    job_title_short,
    job_location,
    job_via, 
    salary_year_avg
FROM
	job_postings_fact
WHERE
	job_postings_fact.salary_year_avg >= 65000;
-- ORDER BY	salary_year_avg ASC;

/*
Problem 6: 
In the job_postings_fact table get the job_id, job_title_short, job_location, job_via, and salary_year_avg columns. 
Only get jobs that have an average yearly salary greater than $55,000.
*/

SELECT 
	job_id,
    job_title_short, 
    job_location, 
    job_via,
    salary_year_avg
FROM
	job_postings_fact
WHERE
	salary_year_avg > 55000;
-- ORDER BY	salary_year_avg ASC;

/*
Problem 7: 
In the job_postings_fact table get the job_id, job_title_short, job_location, job_via, and salary_year_avg columns. 
Only get jobs that have an average yearly salary less than $110,000.
*/
SELECT
	job_id,
    job_title_short,
    job_location,
    job_via,
    salary_year_avg
FROM
	job_postings_fact
WHERE
	salary_year_avg < 110000
-- ORDER BY	salary_year_avg DESC;