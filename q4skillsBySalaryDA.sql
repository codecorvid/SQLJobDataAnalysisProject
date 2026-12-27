/*
    Question: What are the top skills based on salary for my role?
    Role: Data Analyst
    Q2 was 'What skills do the top paying jobs have'
    Q4 is 'Which skills have the highest avg salary'
*/

SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 2) AS avg_salary
FROM skills_dim
INNER JOIN skills_job_dim ON skills_job_dim.skill_id = skills_dim.skill_id
INNER JOIN job_postings_fact ON job_postings_fact.job_id = skills_job_dim.job_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = true
    AND job_title NOT LIKE '%Senior%'
    AND job_title NOT LIKE '%Principal%'
    AND job_title NOT LIKE '%Director%'
    AND job_title NOT LIKE '%Manager%'
    AND job_title NOT LIKE '%Lead%'
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;