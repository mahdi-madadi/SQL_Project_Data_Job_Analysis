/*
Questions: What are the top paying data analyst jobs?
    - Identify the top 10 highest paying data analyst roles that are available remotely.
    - Focus on job postings with specified salaries (remove nulls).
    - Why? Highlight the top-paying opportunities for Data Analysts, offerinng insights into employment trends and salary expectations in the field.
*/


-- Using simple SQL query to retrieve the top 10 highest paying Data Analyst jobs that are available remotely.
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


-- Using CTEs to retrieve the top 10 highest paying Data Analyst jobs that are available remotely, filtering out any records with null salaries.
WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        job_location,
        job_schedule_type,
        salary_year_avg,
        job_posted_date,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN
        company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE 
        job_title = 'Data Analyst' AND
        job_location = 'Anywhere'
)
SELECT
    *
FROM
    top_paying_jobs
WHERE
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;

