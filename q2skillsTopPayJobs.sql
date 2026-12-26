/*
    Question: What are the skills required for these top-paying roles?
    Role: Data Analyst
*/

-- Remote jobs
WITH top_paying_remote AS(
    SELECT 
        job_id,
        job_title,
        company_dim.name AS company_name,
        job_location,
        job_schedule_type,
        job_posted_date, --note: data set only contains 2023 job postings
        job_health_insurance,
        salary_year_avg
    FROM job_postings_fact
    LEFT JOIN company_dim ON company_dim.company_id = job_postings_fact.company_id
    WHERE
        job_title_short = 'Data Analyst'
        AND job_title NOT LIKE '%Senior%'
        AND job_title NOT LIKE '%Principal%'
        AND job_title NOT LIKE '%Director%'
        AND job_title NOT LIKE '%Manager%'
        AND job_title NOT LIKE '%Lead%'
        AND job_location = 'Anywhere'
        AND salary_year_avg IS NOT NULL)

SELECT 
    top_paying_remote.*,
    skills_dim.skills
FROM top_paying_remote
INNER JOIN skills_job_dim ON skills_job_dim.job_id = top_paying_remote.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
ORDER BY
    salary_year_avg DESC
LIMIT 20;

