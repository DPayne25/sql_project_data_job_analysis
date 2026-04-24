Source: https://youtu.be/7mz73uXD9DA?si=IPXo-rPbtPJ1KjI8
http://lukeb.co/sql_jobs_db
http://lukeb.co/sql_invoices_db

# Basic

```SQL
/* 
QUESTION 1:
Get the unique (distinct) job locations in the `job_postings_fact` table. Oreder in alphabetical order (ascending order).
*/
SELECT DISTINCT
	job_location
FROM
	job_postings_fact
ORDER BY
	job_location;
   
/* 
QUESTION 2:
In the `job_postings_fact` table get the columns `job_id`, `job_title_short`, `job_location`, and `job_via` columns. 
And order it in ascending order by `job_location`. 
*/
SELECT
	job_id,
    job_title_short,
    job_location, 
    job_via
FROM
	job_postings_fact
ORDER BY
	job_location;
    
/* 
QUESTION 3: 
In the `job_positings_fact` table get the columns `job_id`, `job_title_short`, `job_location`, `job_via`, and `salary_year_avg` columns. 
And only look at rows where `job_title_short is 'Data Engineer'. 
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
	job_title_short = 'Data Engineer';    
```

---

## Comparison

```SQL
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
```

## Practice Problem 1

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
```

## Wildcards

```SQL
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

```


## Alias: AS

```SQL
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
```

## Practice Problem 2

```SQL
/*
Look for non-senior data analyst or business analyst roles.
	Only get job title that include either 'Data' or 'Business'
	Also include Those with 'Analyst' in any part of the title
	Don't inlcude any job titles with 'Senior' followed by any character
Get the job title, location, and average yearly salary
*/ 
SELECT 
	jp.job_title,
    jp.job_location,
    jp.salary_year_avg
FROM 
	job_postings_fact AS jp
WHERE
  (jp.job_title  LIKE '%Data%' OR jp.job_title LIKE '%Buisness%') 
  AND
  (jp.job_title LIKE '%Analyst%') 
  AND
  jp.job_title NOT LIKE '%Senior%';
```

## Operations

 
```SQL
/*
Problem 1:
In the invoices_fact table add the hours_spent to the hours_rate. 
This could be used to prioritze tasks, higher values could indicate 
tasks that are both time-intensive and costly, therefore requiring early attention.
*/

SELECT
	hours_spent + hours_rate
FROM
	invoices_fact;


/*
Problem 2: 
In the invoices_fact table divide the hours_spent by the hours_rate. 
Return the activity_id as well. This helps give us an efficiency 
ration a lower ratio could indicate a more cost-efficient task.
*/

SELECT
	activity_id,
    hours_spent / hours_rate
FROM invoices_fact;
```


## Aggregation

```SQL
/*
Problem 1:
In the job_positings_fact table calculate the total sum of the average yearly salary (salary_year_avg) for all job positins thatr are marked as fully remote (job_work_from_home is TRUE) and divide it by the total count of the salar_year_avg. To get the total average yearly salary for fully remote jobs. Ensure to only include job positings where a yearly salary is specified (if salary_year_avg is not NULL).
*/
SELECT 
	(SUM(salary_year_avg) / COUNT(salary_year_avg)) AS avg_remote_jobs 
FROM 
	job_postings_fact
WHERE
	job_work_from_home = TRUE
	AND
	salary_year_avg IS NOT NULL;
    



/*
Problem 2:
In the job_positings_fact table count the total number of job positings that offer health insuranc. use the job_health_insurance column to determine if a job poisting offers health insurance (TRUE means it does offer health insurance).
*/
SELECT 
	COUNT(jp.job_health_insurance)
FROM
	job_postings_fact AS jp
WHERE
	jp.job_health_insurance = TRUE;



/*
Problem 3:
In the job_positngs_fact table count the number of job positings available for each country. Use the job_country column to group the job postings, and count the nubmer of job postings (job_id) within each country group.
*/

SELECT 
	jp.job_country,
    COUNT(jp.job_id)
FROM
	job_postings_fact AS jp
GROUP BY
	jp.job_country;



```

## Practice Problem 3

```SQL
/*
- Calculates the current month's total earnings per project
- Caculate a scenario where the hourly rate increases by $5
- Why?
  - See the difference if we raiesed the hourly rate
  - Figure out what's a reasonable raise
*/

SELECT 
	project_id,
    SUM(hours_spent * hours_rate) AS project_original_cost,
    SUM(hours_spent * (hours_rate + 5)) AS project_projected_cost
FROM
	invoices_fact
GROUP BY
	project_id;
```

## NULL Values 

```SQL
/*
Problem 1:
We're going to check that all skills that do not have a category assigned  to it. This can be useful for validating the data. So, get all skills from the skill_dim table that don't have a type classification assigned to them. Return the skill_id and skills.
*/
SELECT 
	skill_id,
    skills,
FROM 
	skills_dim
WHERE
	skills_dim.type IS NOT NULL;

/*
Problem 2:
Identify all job postings that have neither an annual average salary (salary_year_avg) nor an hourly average salary (salary_hour_avg) in the job_postings_fact trabel. Return the job_id, job_title, salary_year_avg, salary_hour_avg. This can be useful to look at positings where there's no compensation.
*/
SELECT 
	jp.job_id,
    jp.job_title, 
    jp.salary_year_avg, 
    jp.salary_hour_avg
FROM
	job_postings_fact AS jp
WHERE 
	salary_year_avg IS NULL
    AND -- Meant for jobs with no compensation.
    salary_hour_avg IS NULL;


```


## JOINs

```SQL
/*
Problem 1:
Retrieve the list of job titles (job_title) and the corresponding company names (name) for all job positings that mention "Data Scientist" in the job title. Use the job_positings_fact and company_dim tables for this query.
*/
SELECT
	jp.job_title,
    cp.name AS company_name
FROM
	job_postings_fact AS jp
LEFT JOIN
	company_dim AS cp
    ON
    	jp.company_id = cp.company_id;


/*
Problem 2:
Fetch all job postings, including their job titles (job_title) and the names of hte skills required (skills), even if no skills are listed for a job. Ensure that the job is located in "New York" and offers "Health Insurance". USe the job_postings_fact, skils_job_dim, and skills_dim tables.
*/
SELECT
	jp.job_title,
--    jp.job_location,
--    jp.job_health_insurance,
    sk.skills
FROM
	job_postings_fact AS jp
LEFT JOIN
	skills_job_dim AS sj
    ON 
    	jp.job_id = sj.job_id
LEFT JOIN
	skills_dim AS sk 
    ON 
    	sj.skill_id = sk.skill_id
WHERE
	jp.job_location LIKE '%New York%'
    AND
    jp.job_health_insurance = TRUE;


```

## Order of Execution

### Full Order of Execution
1. FROM / JOIN
	- Specifies the tables to retrieve data from and how to join them.
2. WHERE
	- Filters rows based on conditions.
3. GROUP BY
	- Group rows share a property so aggregate functions can be applied.
4. HAVING
	- Filters groups based on aggregate conditions (used after `GROUP BY`).
5. SELECT
	- Select specific columns to display in the final result.
6. DISTINCT
	- Removes duplicate rows from the result set (applied after `SELECT`).
7. ORDER BY
	- Sorts the results set based on specified columns/values.
8. LIMIT / OFFSET
	- Limits the number of rows returned, often used for pagination.


![[Order of Execution Visualized.png]]

### Order to Write Commands

1. SELECT
2. FROM
3. WHERE
4. GROUP BY column
5. HAVING
6. ORDER BY column1 [ASC|DESC] ...
7. LIMIT number;

![[Order to Write Commands.png]]

### Why This Order?
- This sequence ensures SQL queries are processed efficiently and logically.
- Data sources and joins are defined first; filtering happens early to reduce the amount of data processed, grouping and aggregation follow, then specific fields are selected, and finally, the output is ordered and limited.
- This flow reflects the logical processing order necessary to construct the final dataset and optimization principles databases use to execute queries efficiently.
 
## Practice Problem 4 
*YouTube course skips this problem but is available in paid version*

## Practice Problem 5
```SQL
/*
Find the average salary and number of job postings for each skill for this:
Hint: Use LEFT JOIN to combine skills_dim, skills_job_dim, and job_postings_fact tables.
Why? Understand the demand and pay for skills
*/
SELECT
	sk.skills AS skill_name,
	COUNT(jp.job_id) AS number_of_job_postings,
	AVG(jp.salary_year_avg) AS average_salary_for_skill
FROM
	job_postings_fact AS jp
LEFT JOIN
	skills_job_dim AS sj
    ON 
    	jp.job_id = sj.job_id
LEFT JOIN
	skills_dim AS sk 
    ON 
    	sj.skill_id = sk.skill_id
WHERE
	sk.skills IS NOT NULL
GROUP BY
	sk.skills;

```

# Advanced PostgreSQL Setup

## Common Data Types
`INT` - A whole number
`NUMERIC (precision, scale)` - A precise number with fixed decimal points
`TEXT` - A string of characters with unlimited length
`VARCHAR(n)` - A variable-length string. Provides a maximum character limit
`BOOLEAN` - TRUE/FALSE/NULL
`DATE` - Specific date without time. Format: "YYYY-MM-DD"
`TIMESTAMP` - A specific date and time without timezone. Format: "YYYY-MM-DD HH:MM:SS"
`TIMESTAMP WITH TIME ZONE` - A specific data and time with the time zone information. Format Example: "2024-02-06 15:04:05+00:00"

## Manipulate Tables
`CREATE TABLE`: create tables
`INSERT INTO`: add columns (data) to your tables
`ALTER TABLE`: alter tables
	`ADD`: add columns
	`RENAME COLUMN`: rename columns
	`ALTER COLUMN`: change the datatype of a column
	`DROP COLUMN`: delete a column
`DROP TABLE`: delete tables

```sql
/*

CREATE - create tables from scratch

*/

  

CREATE TABLE job_applied (

    job_id INT,

    application_sent_date DATE,

    custom_resume BOOLEAN,

    resume_file_name VARCHAR(255),

    cover_letter_sent BOOLEAN,

    cover_letter_file_name VARCHAR(255),

    status VARCHAR(50)

);

  

/*

INSERT INTO - used to insert data into a table

VALUES - specify the dat you want to add

  

SQL

INSERT INTO table_name (column_name1, column_name2, ...)

VALUES (value1, value2, ...);

  

*/

  

INSERT INTO job_applied (

                job_id,

                application_sent_date,

                custom_resume,

                resume_file_name,

                cover_letter_sent,

                cover_letter_file_name,

                status

            )

VALUES      (

                1,

                '2024-02-01',

                true,

                'resume_01.pdf',

                true,

                'cover_letter_01.pdf',

                'submitted'

            ),

            (

                2,

                '2024-02-02',

                false,

                'resume_02.pdf',

                false,

                NULL,

                'interview scheduled'

            ),

            (

                3,

                '2024-02-03',

                true,

                'resume_03.pdf',

                true,

                'cover_letter_03.pdf',

                'ghosted'

            ),

            (

                4,

                '2024-02-04',

                true,

                'resume_04.pdf',

                false,

                NULL,

                'submitted'

            ),

            (

                5,

                '2024-02-05',

                false,

                'resume_05.pdf',

                true,

                'cover_letter_05.pdf',

                'rejected'

            );

  

SELECT * FROM job_applied;

  

/*

ALTER TABLE - used to select the table that you will add, delete, or modify columns in.

Similar to using FROM to specify a table for querying.

  

SQL

ALTER TABLE table_name

-- ADD column_name datatype;

-- RENAME COLUMN column_name TO new_name;

-- ALTER COLUMN column_name TYPE datatype;

-- DROP COLUMN column_name;

  

*/

  

ALTER TABLE job_applied

ADD contact VARCHAR(50);

  

/*

UPDATE - used to modify existing data in a table.

SET - specifies the column to be update and the new value for that column.

WHERE - filters which rows to update based on a condition.

*/

  

UPDATE job_applied

SET contact = 'Erlich Bachman'

WHERE job_id = 1;

  

UPDATE job_applied

SET contact = 'Dinesh Chugtai'

WHERE job_id = 2;

  

UPDATE job_applied

SET contact = 'Bertram Gilfoyle'

WHERE job_id = 3;

  

UPDATE job_applied

SET contact = 'Jian Yang'

WHERE job_id = 4;

  

UPDATE job_applied

SET contact = 'Big Head'

WHERE job_id = 5;

  

SELECT *

FROM job_applied;

  
  

/*

RENAME COLUMN - rename a column in an existing table

  

SQL

ALTER TABLE table_name

RENAME COLUMN old_name TO new_name;

  

*/

  
  

ALTER TABLE job_applied

RENAME COLUMN contact TO contact_name;

  

SELECT *

FROM job_applied;

  

/*

ALTER COLUMN - used to modify the properties of an existing column in a table.

  

Change Data Type: Modify the column's data type, subject to compatibility between the old and new types.

  

SQL

ALTER TABLE table_name

ALTER COLUMN column_name TYPE new_data_type;

  

Limitations: Certain data types cannot be changed.

  

Set/Change Default Value: Assign a default value to the column, which will be used for the new rows if no value is specified.

  

SQL

ALTER TABLE table_name

ALTER COLUMN column_name SET DEFAULT default_value;

  
  

Drop Default Value: Remove the default value from the column if one exists.

  

SQL

ALTER TABLE table_name

ALTER COLUMN column_name DROP DEFAULT;

  

*/

  

ALTER TABLE job_applied

ALTER COLUMN contact_name TYPE TEXT;

  

SELECT *

FROM job_applied;

  
  

/*

DROP COLUMN - delete a column

  

SQL

ALTER TABLE table_name

DROP COLUMN column_name;

*/

  

ALTER TABLE job_applied

DROP COLUMN contact_name;

  

SELECT *

FROM job_applied;

  

/*

DROP TABLE - delete an existing table

**Be extremely careful when you do this**

  

SQL

DROP TABLE job_applied;

  

*/

  

DROP TABLE job_applied;
```

## Database Load

### 1_create_tables.sql

```SQL
-- Create company_dim table with primary key

CREATE TABLE public.company_dim(

    company_id INT PRIMARY KEY,

    name TEXT,

    link TEXT,

    link_google TEXT,

    thumbnail TEXT

);

  

-- Create skills_dim table with primary key

CREATE TABLE public.skills_dim(

    skill_id INT PRIMARY KEY,

    skills TEXT,

    type TEXT

);

  

-- Create job_postings_fact table with primary key

CREATE TABLE public.job_postings_fact(

    job_id INT PRIMARY KEY,

    company_id INT,

    job_title_short VARCHAR(255),

    job_title TEXT,

    job_location TEXT,

    job_via TEXT,

    job_schedule_type TEXT,

    job_work_from_home BOOLEAN,

    search_location TEXT,

    job_posted_date DATE,

    job_no_degree_mention BOOLEAN,

    job_health_insurance BOOLEAN,

    job_country TEXT,

    salary_rate TEXT,

    salary_year_avg NUMERIC,

    salary_hour_avg NUMERIC,

    FOREIGN KEY (company_id) REFERENCES public.company_dim(company_id)

);

  

-- Create skills_job_dim table with a composite primary key and foreign keys

CREATE TABLE public.skills_job_dim(

    job_id INT,

    skill_id INT,

    PRIMARY KEY (job_id, skill_id),

    FOREIGN KEY (job_id) REFERENCES public.job_postings_fact(job_id),

    FOREIGN KEY (skill_id) REFERENCES public.skills_dim(skill_id)

);

  

-- Set ownership of the tables to the postgres user

ALTER TABLE public.company_dim OWNER TO postgres;

ALTER TABLE public.skills_dim OWNER TO postgres;

ALTER TABLE public.job_postings_fact OWNER TO postgres;

ALTER TABLE public.skills_job_dim OWNER TO postgres;

  

-- Create indexes on foreign key columns for better performance

CREATE INDEX idx_company_id ON public.job_postings_fact(company_id);

CREATE INDEX idx_skill_id ON public.skills_job_dim(skill_id);

CREATE INDEX idx_job_id ON public.skills_job_dim(job_id);
```

### 2_modify_tables

```SQL
/*
COPY company_dim
FROM ''
DELIMITER ',' CSV HEADER;
  
COPY job_postings_fact
FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\all_data_folders\csv_files\job_postings_fact.csv'
DELIMITER ',' CSV HEADER;

COPY skills_dim
FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\all_data_folders\csv_files\skills_dim.csv'
DELIMITER ',' CSV HEADER;

COPY skills_job_dim
FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\all_data_folders\csv_files\skills_job_dim.csv'
DELIMITER ',' CSV HEADER;

*/

-- ==================================================================================================================

  

-- I had to use the instructions in 'lukeb\sql_load\3_modify_tables.sql'

  

-- ==================================================================================================================

  

/*

NOTE: If you are having issues with permissions. And you get error:

  

'could not open file "[your file path]\job_postings_fact.csv" for reading: Permission denied.'

  

1. Open pgAdmin

2. In Object Explorer (left-hand pane), navigate to `sql_course` database

3. Right-click `sql_course` and select `PSQL Tool`

    - This opens a terminal window to write the following code

4. Get the absolute file path of your csv files

    5. Find path by right-clicking a CSV file in VS Code and selecting “Copy Path”

6. Paste the following into `PSQL Tool`, (with the CORRECT file path)

  

\copy company_dim FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\csv_files\company_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

  

\copy skills_dim FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\csv_files\skills_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

  

\copy job_postings_fact FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\csv_files\job_postings_fact.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

  

\copy skills_job_dim FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\csv_files\skills_job_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

  

*/

  

SELECT *

FROM company_dim;
```

## Date Functions

### handling_dates.sql

```SQL
/*

::DATE

  

SELECT

    timestamp_column::DATE AS date_column

FROM

    table_name;

  

`::` - used for casting, which means converting a value from one data type to another

  

::DATE - convert this value into a date format

*/

  

SELECT '2023-02-19';

  

SELECT '2023-02-19'::DATE;

  

SELECT

    '2023-02-19'::DATE,

    '123'::INT,

    'true'::BOOLEAN,

    '3.14'::REAL;

  
  

SELECT

    job_title_short AS title,

    job_location AS location,

    job_posted_date AS date_time

FROM

    job_postings_fact;

  

SELECT

    job_title_short AS title,

    job_location AS location,

    job_posted_date::DATE AS date_time

FROM

    job_postings_fact;

  

/*

AT TIME ZONE

  

`AT TIME ZONE` - converts timestamps between different time zones

It can be used on timestamps with or without time zone information

  

TIMESTAMP

    2024-02-06 15:04:05

  

    SELECT

        column_name AT TIME ZONE 'EST'

    FROM

        table_name;

  

TIMESTAMP WITH TIME ZONE

    2024-02-06 15:04:05+00:00

    SELECT

        column_name AT TIME ZONE 'UTC'

        AT TIME ZONE 'EST'

    FROM

        table_name;

  

docs: https://postgresql.org/docs/7.2/timezones.html

*/

  

SELECT

    job_title_short AS title,

    job_location AS location,

    job_posted_date AT TIME ZONE 'EST' AS date_time

FROM

    job_postings_fact

LIMIT 5;

  
  

/*

EXTRACT

  

`EXTRACT` - gets field (e.g., year, month, day) from a date/time value

  

SELECT

    EXTRACT(MONTH FROM column_name) AS column_month

FROM

    table_name;

  

*/

  

SELECT

    job_title_short AS title,

    job_location AS location,

    job_posted_date AT TIME ZONE 'EST' AS date_time,

    EXTRACT(MONTH FROM job_posted_date) AS dat_month

FROM

    job_postings_fact

LIMIT 5;

  
  

-- How job postings are trending month to month

  

SELECT

    COUNT(job_id) AS job_count,

    EXTRACT(MONTH FROM job_posted_date) AS month

FROM

    job_postings_fact AS jp

WHERE

    jp.job_title_short LIKE '%Data Engineer%'

GROUP BY

    month

ORDER BY

    COUNT(job_id) DESC;
```


### Practice Problems

```SQL
/*
Problem 1
Write a query to find the average salary both yearly (`salary_year_avg`) and hourly (`salary_hour_avg`) for job postings that were posted after June 1, 2023. Group the results by job schedule type.
*/
SELECT
    jp.job_schedule_type,
    AVG(jp.salary_year_avg) AS avg_salary_year,
    AVG(jp.salary_hour_avg) AS avg_salary_hour
FROM
    job_postings_fact AS jp
WHERE
    jp.job_posted_date > '2023-06-01'
    AND
    jp.job_schedule_type IS NOT NULL
    AND (
        salary_year_avg IS NOT NULL
        OR
        salary_hour_avg IS NOT NULL
    )
GROUP BY
    jp.job_schedule_type;


/*
Problem 2
Write a query to count the number of job postings for the each month in 2023, adjusting the `job_posted_date` to be in 'America/New_York' time zone before extracting (hint) the month. Assume the `job_posted_date` is stored in UTC. Group by and order by the month.
*/
SELECT
    COUNT(jp.job_id) AS job_count,
    EXTRACT(MONTH FROM jp.job_posted_date AT TIME ZONE 'America/New_York') AS month,
    EXTRACT(YEAR FROM jp.job_posted_date) AS year
FROM
    job_postings_fact AS jp
WHERE
    EXTRACT(YEAR FROM jp.job_posted_date) = 2023
GROUP BY
    month,
    year
ORDER BY
    month;


/*
Problem 3
Write a query to find companies (include company name) that have posted jobs offering health insurance, where these postings were made in the second quarter of 2023. Use date extradction to filter by quarter.
*/
SELECT

    cd.name AS company_name,

    jp.job_posted_date AS job_date

FROM

    job_postings_fact AS jp

LEFT JOIN

    company_dim AS cd

    ON jp.company_id = cd.company_id

WHERE

    jp.job_health_insurance = true

    AND

    EXTRACT(YEAR FROM jp.job_posted_date) = 2023

    AND

    EXTRACT(QUARTER FROM jp.job_posted_date) = 2;

  
  

/*

ALTER TABLE job_postings_fact

ALTER COLUMN job_posted_date TYPE TIMESTAMP;

*/

```


## Practice Problems 6

### Create Tables form Other Tables
Question:
- Create three tables:
	- Jan 2023 jobs
	- Feb 2023 jobs
	- Mar 2023 jobs
- Foreshadowing: This will be used in another practice problem below.
- Hints:
	- Use `CREATE TABLE table_name AS` syntax to create your table
	- Look at a way to filter out only specific months (`EXTRACT`)


## Case Expressions

A `CASE` expression in SQL is a way to apply conditional logic within your SQL queries.

```SQL
SELECT
	CASE 
		WHEN column_nume = 'Value1' THEN 'Description for Value1'
		When column_name = 'Value2' THEN 'Description for Value2'
		ELSE 'Other'
	END AS column_description
FROM
	table_name;
```

`CASE` - begins the expression
`WHEN` - specifies the condition(s) to look at
`THEN` - what to do when the condition is `TRUE`
`ELSE` (optional) - provides output if none of the `WHEN` conditions are met
`END` - concludes the CASE expression

### Practice Problems


```SQL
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
```


## Subqueries & CTEs

**Subqueries** and **Common Table Expressions** (CTEs): Used for organizing and simplifying complex queries.
- Helps break down the query into smaller, more manageable parts
- When to use one over the other?
	- **Subqueries** are for simpler queries
	- **CTEs** are for more complex queries
### Subqueries
**Subqueries**: query nested inside a larger query
- It can be used in `SELECT`, `FROM`, and `WHERE` clauses.
```SQL
SELECT *
FROM ( -- SubQuery starts here
	SELECT *
	FROM job_postings_fact
	WHERE EXTRACT(MONTH FROM job_posted_date) = 1
)AS january_jobs;
-- SubQuery ends here
```

```SQL
SELECT

    company_id,

    name AS company_name

FROM

    company_dim

WHERE company_id IN (

    SELECT  

        company_id

    FROM

        job_postings_fact AS jp

    WHERE

        jp.job_no_degree_mention = true

    ORDER BY

        company_id

);
```

### CTEs
**Common Table Expressions (CTEs):** define a temporary result set that you can reference
- Can reference within a `SELECT`, `INSERT`, `UPDATE`, or `DELETE` statement
- Defined with `WITH`
- Exists only during the execution of a query
- It's a defined query that can be referenced in the main query or other CTEs
```SQL
WITH january_jobs AS ( --CTE definition starts here
	SELECT * 
	FROM job_positings_fact
	WHERE EXTRACT (MONTH FROM job_posted_date) = 1
) -- CTE definition ends here

SELECT *
FROM january_jobs;
```

```SQL
/*
Find the companies that have thel most job openings.
- Get the total number of job postings per company id (job_postings_fact)
- Return the total number of jobs with the company name (company_dim)
*/
WITH company_job_count AS (

    SELECT

        company_id,

        COUNT(*) AS cnt

    FROM  

        job_postings_fact AS jp

    GROUP BY

        company_id

)

  

SELECT

    cd.name,

    company_job_count.cnt

FROM

    company_dim AS cd

LEFT JOIN company_job_count ON company_job_count.company_id = cd.company_id

WHERE

    company_job_count.job_title_short = 'Data Analyst'

ORDER BY

    cd.name;
```

### Practice Problems

```SQL
/*

Question 1:

Identify the top 5 skills  that are most frequently mentioned in job postings. Use a subquery to find the skill IDs with the highest counts in the `skill_job_dim` table and then join this result with the `skills_dim` table to get the skill names.

*/

SELECT

    sd.skills,

    sc.skill_count

FROM skills_dim AS sd

INNER JOIN (

    SELECT

        skill_id,

        COUNT(*) AS skill_count

    FROM skills_job_dim

    GROUP BY skill_id

) AS sc ON sd.skill_id = sc.skill_id

ORDER BY sc.skill_count DESC

LIMIT 5;

  

/*

Question 2:

Determine the size category ('Small', 'Medium', or 'Large') for each company by first identifying the number of job postings they have. Use a subquery to calculate the total job postings per company. A company is considered 'Small' if it has less than 10 job postings, 'Medium' if the number of job postings is between 10 and 50, and 'Large' if it has more than 50 job postings. Implement a subquery to aggregate job counts per company before classifying them based on size.

*/

  

SELECT

    cd.name,

    CASE

        WHEN job_count < 10 THEN 'Small'

        WHEN job_count BETWEEN 10 AND 50 THEN 'Medium'

        ELSE 'Large'

    END AS company_size

FROM company_dim AS cd

LEFT JOIN (

    SELECT

        job_postings_fact.company_id,

        COUNT(*) AS job_count

    FROM job_postings_fact

    GROUP BY job_postings_fact.company_id

) AS job_counts ON cd.company_id = job_counts.company_id

ORDER BY

    company_size;
```

## Practice Problem 7

```SQL
/*
Find the count of the number of remote job postings per skill
	- display the top 5 skills by their demand in remote jobs
	- Include skill ID, name, and count of postings requiring the skill
*/

  

WITH remote_job_skills AS (

    SELECT

        skill_id,

        COUNT(*) as skill_count

    FROM

        skills_job_dim AS skills_to_job

    INNER JOIN job_postings_fact AS job_postings ON job_postings.job_id = skills_to_job.job_id

    WHERE

        job_postings.job_work_from_home = true

    GROUP BY

        skill_id

)

  

SELECT

    skills.skill_id,

    skills As skill_name,

    skill_count

FROM

    remote_job_skills

INNER JOIN skills_dim AS skills ON skills.skill_id = remote_job_skills.skill_id

ORDER BY

    skill_count DESC

    LIMIT 5;


``` 

## UNION Operators

Combine result sets of two or more `SELECT`statement into a single result set.
	-  `UNION`: Remove duplicate rows
```SQL
SELECT column_name
FROM table_onle
UNION -- combine the two tables
SELECT column_name
FROM table_two;
```

	-  `UNION ALL`: Includes all duplicate rows
```SQL
SELECT column_name
FROM table_onle
UNION ALL -- combine the two tables
SELECT column_name
FROM table_two;
```
Note: Each `SELECT` statement within the `UNION`must have the same number of columns in the result sets with similar data types.

### UNION

```SQL
-- Get jobs and companies from January

  

SELECT

    job_title_short,

    company_id,

    job_location

FROM

    january_jobs

UNION

SELECT

    job_title_short,

    company_id,

    job_location

FROM

    february_jobs

    UNION

SELECT

    job_title_short,

    company_id,

    job_location

FROM

    march_jobs;
```

### UNION ALL

```SQL
-- Get jobs and companies from January

  

SELECT

    job_title_short,

    company_id,

    job_location

FROM

    january_jobs

  

UNION ALL

SELECT

    job_title_short,

    company_id,

    job_location

FROM

    february_jobs

  

UNION ALL

SELECT

    job_title_short,

    company_id,

    job_location

FROM

    march_jobs;
```

### Practice Problem

```SQL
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
```

## Practice Problem 8
```SQL
/*

Find job postings from the first quarter that havea salary greater than $70,000

- Combine job postings tables from the first quarter of 2023 (Jan-Mar)

- Gets job postings with an average yearly salary > $70,000

*/

  

SELECT

    q1_job_postings.job_title_short,

    q1_job_postings.job_location,

    q1_job_postings.job_via,

    q1_job_postings.job_posted_date::DATE,

    q1_job_postings.salary_year_avg

FROM (

    SELECT *

    FROM january_jobs

    UNION ALL

    SELECT *

    FROM february_jobs

    UNION ALL

    SELECT *

    FROM march_jobs

) AS q1_job_postings

  

WHERE

q1_job_postings.salary_year_avg > 70000

AND

q1_job_postings.job_title_short = 'Data Engineer';
```


# Project

## Goal
1. You are an aspiring data nerd looking to analyze the top-paying roles and skills
2. You will create SQL queries to explore this large dataset specific to you
3. For those job searching or looking for a promotion; you can not only use this project to showcase experience BUT also to extract what roles/skills you should target

## Project Questions
03:01:03

1. What are the top-paying jobs for my role? ^PQ1
2. What are the skills required for these top-paying roles?
3. What are the most in-demand skills for my role?
4. What are the top skills based on salary for my role?
5. What are the most optimal skills to learn?
	- Optimal: High Demand & High Paying

## PQ 1
[[SQL for Data Analytics in 4 Hours#^PQ1]]

### Insights
- The highest paying onsite jobs for *Data Engineers* are in New York. (Top 4)
	- Companies: **Durlston Partners**, **Netflix**
- The highest paying remote jobs for *Data Engineers*
![[PQ1-Onsite_Output.png]]

![[PQ1-Remote_Output.png]]


```SQL
/*
What are the top-paying jobs for my role?
*/

-- My Initial Solution
  
SELECT

    cd.name AS company_name,

    jp.job_title_short,

    CASE  

        WHEN jp.job_location IS NULL THEN 'Remote'

        ELSE jp.job_location

    END AS job_location,

    jp.salary_year_avg

FROM job_postings_fact AS jp

LEFT JOIN

    company_dim AS cd ON jp.company_id = cd.company_id

WHERE

    jp.job_title_short = 'Data Engineer'

    AND

    jp.salary_year_avg IS NOT NULL

ORDER BY

    jp.salary_year_avg DESC

LIMIT 10;


-- ===========================================================================
-- ===========================================================================


-- My Solution After Review

SELECT

    cd.name AS company_name,

    jp.job_title_short,

    CASE  

        WHEN jp.job_location = 'Anywhere' THEN 'Remote' -- NULL in job_location does not imply 'Remote'

        ELSE jp.job_location

    END AS job_location,

    jp.job_schedule_type,

    CONCAT('$', jp.salary_year_avg) AS avg_salary -- Remembered from Mere Mortals

FROM job_postings_fact AS jp

LEFT JOIN

    company_dim AS cd ON jp.company_id = cd.company_id

WHERE

    jp.job_title_short = 'Data Engineer'

    AND

    jp.salary_year_avg IS NOT NULL

    AND

    jp.job_location = 'Anywhere' -- Focuses on remote jobs only

    AND

    jp.job_location IS NOT NULL

ORDER BY

    jp.salary_year_avg DESC

LIMIT 10;


```


## PQ2

```SQL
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

    --    AND

    --    jp.job_location = 'Anywhere' -- Focuses on remote jobs only

        AND

        jp.job_location IS NOT NULL

    ORDER BY

        jp.salary_year_avg DESC

    LIMIT 10

)

SELECT

    DISTINCT sd.skills AS skill_name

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

--    AND

--    jp.job_location = 'Anywhere' -- Focuses on remote jobs only

    AND

    jp.job_location IS NOT NULL

    AND

    jp.job_id IN (top_job_ids.job_id)

ORDER BY

        jp.salary_year_avg DESC;
```

## PQ3

```SQL
/*

What are the most in-demand skills for my role?

*/

  

-- My Initial Solution

  
  

SELECT

    sd.skills as skill_name,

    COUNT(jp.job_id) AS job_count

FROM job_postings_fact AS jp

LEFT JOIN

    company_dim AS cd ON jp.company_id = cd.company_id

LEFT JOIN

    skills_job_dim AS sjd ON jp.job_id = sjd.job_id

LEFT JOIN

    skills_dim AS sd ON sjd.skill_id = sd.skill_id

WHERE

    jp.job_title_short = 'Data Engineer'

GROUP BY

    sd.skills

ORDER BY

    job_count DESC

LIMIT 10;

  
  
  

-- ===============================================================================

  

-- Guided solution

  

/*

Question: WHAT are the most in-demand skillls for data analysts?

- Join job postings to inner join table similar to query 2

- Identify the top 5 in-demand skills for a data analyst.

- Focus on all job postings.

- Why? Retrieves the top 5 skills with the highest demand in the job market,

    providing insights into the most valuable skills for job seekers.

*/

  

SELECT

    skills,

    COUNT(skills_job_dim.job_id) AS demand_count

FROM job_postings_fact AS jp

INNER JOIN skills_job_dim ON jp.job_id = skills_job_dim.job_id

INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id

GROUP BY skills

ORDER BY demand_count DESC

LIMIT 5;

  
  
  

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

## PQ4

```SQL
/*

Quesition: What are the top skills based aon salary for my role?

*/

  

-- My Initial Solution

  

SELECT

    sd.skills as skill_name,

    AVG(jp.salary_year_avg) AS avg_salary

FROM job_postings_fact AS jp

LEFT JOIN

    company_dim AS cd ON jp.company_id = cd.company_id

LEFT JOIN

    skills_job_dim AS sjd ON jp.job_id = sjd.job_id

LEFT JOIN

    skills_dim AS sd ON sjd.skill_id = sd.skill_id

WHERE

    jp.salary_year_avg IS NOT NULL

    AND

    jp.job_title_short = 'Data Engineer'

GROUP BY

    sd.skills

ORDER BY

    avg_salary DESC

LIMIT 5;

  
  

-- ===================================================================================

  

/*

What are the top skills based on salary?

- Look at the average salary associated with each skill for data analyst roles

- Focuses on roles with specified salaries , regardless of location

- Why? It reveals how different skills impact salary levels for Data Analysts and

    helps identify the most financially rewarding skills to acquire or improve

*/

  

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

    -- AND job_work_from_home = TRUE

GROUP BY skills

ORDER BY avg_salary DESC

LIMIT 25;
```

## PQ5

```SQL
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
```