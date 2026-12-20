/*
Find the count of remote job postings per skill
    - Display the top 5 skills by their demand in remote jobs
    - Include skill ID, name, and count of postings requiring the skill
*/

-- Basic method
SELECT 
    skills_job_dim.skill_id,
    skills_dim.skills,
    COUNT(job_postings_fact.job_id) AS remote_job_postings_count
FROM job_postings_fact
LEFT JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
LEFT JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_postings_fact.job_location = 'Anywhere'
GROUP BY skills_dim.skills, skills_job_dim.skill_id
ORDER BY remote_job_postings_count DESC
LIMIT 5;

-- Using CTE
WITH remote_job_postings AS (
    SELECT 
        skills_job_dim.skill_id,
        skills_dim.skills,
        COUNT(job_postings_fact.job_id) AS remote_job_postings_count
    FROM job_postings_fact
    LEFT JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    LEFT JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_postings_fact.job_location = 'Anywhere' AND job_postings_fact.job_title = 'Data Analyst'
    GROUP BY skills_dim.skills, skills_job_dim.skill_id
)
SELECT 
    skill_id,
    skills,
    remote_job_postings_count
FROM remote_job_postings
ORDER BY remote_job_postings_count DESC
LIMIT 5;


