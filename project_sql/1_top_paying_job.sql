/*
Questions: What are the top paying data analyst jobs?
    - Identify the top 10 highest paying data analyst roles that are available remotely.
    - Focus on job postings with specified salaries (remove nulls).
    - Why? Highlight the top-paying opportunities for Data Analysts, offerinng insights into employment trends and salary expectations in the field.
*/

SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM
    job_postings_fact
WHERE 
    job_title = 'Data Analyst' AND
    job_location = 'Anywhere'  
LIMIT 10;



