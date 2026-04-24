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