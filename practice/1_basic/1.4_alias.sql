/*
Problem 1:
From the job_postings_fact return the following columns: 
job_id, job_title_short, job_location, job_via, job_posted_date, and salary_year_avg. 
Also, rename the following: job_via to job_posted_site and salary_year_avg to avg_yearly_salary.
*/ 
SELECT
	jpf.job_id,
    jpf.job_title_short,
    jpf.job_location, 
    jpf.job_via AS job_posted_site,
    jpf.job_posted_date,
    jpf.salary_year_avg AS avg_yearly_salary
FROM
	job_postings_fact AS jpf;

