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