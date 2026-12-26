/*
    Question: What are the top-paying jobs for my role?
*/

SELECT 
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
    AND salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 20;

