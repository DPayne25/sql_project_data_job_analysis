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
    1. Find path by right-clicking a CSV file in VS Code and selecting “Copy Path”
5. Paste the following into `PSQL Tool`, (with the CORRECT file path)

\copy company_dim FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\csv_files\company_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy skills_dim FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\csv_files\skills_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy job_postings_fact FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\csv_files\job_postings_fact.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy skills_job_dim FROM 'C:\Users\Owner\Downloads\local_projects\sql_project_data_job_analysis\lukeb\csv_files\skills_job_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

*/

SELECT *
FROM company_dim;