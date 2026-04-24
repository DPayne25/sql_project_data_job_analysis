```SQL
/*
Get job details for BOTH 'Data Analyst' or 'Business Analyst' positions
	For 'Data Analyst' jobs only > $100k
	For 'Business Analyst' jobs > $70k
Only includes jobs located in EITHER:
	'Boston, MA'
	'Anywhere' (i.e. Remote Jobs)
*/
SELECT * 
FROM
	job_postings_fact
WHERE
	((job_title_short = 'Data Analyst' AND salary_year_avg > 100000) 
    OR
    (job_title_short = 'Business Analyst' AND salary_year_avg > 70000))
    AND
    job_location IN ('Boston, MA', 'Anywhere');