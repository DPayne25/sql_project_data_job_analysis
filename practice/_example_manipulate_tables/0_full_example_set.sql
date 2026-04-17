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
VALUES      (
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