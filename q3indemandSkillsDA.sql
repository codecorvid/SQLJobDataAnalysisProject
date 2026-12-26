/*
    Question: What are the most in-demand skills for my role?
    Role: Data Analyst
    In-demand: most frequently appearing
*/


SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND job_title NOT LIKE '%Senior%'
    AND job_title NOT LIKE '%Principal%'
    AND job_title NOT LIKE '%Director%'
    AND job_title NOT LIKE '%Manager%'
    AND job_title NOT LIKE '%Lead%'
    AND job_location = 'Anywhere'
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 10;