/*
    Question: What are the most optimal skills to learn?
    Role: Data Analyst
    Optimal: high paying and high demand
*/

SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(salary_year_avg), 2) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_title NOT LIKE '%Senior%'
    AND job_title NOT LIKE '%Principal%'
    AND job_title NOT LIKE '%Director%'
    AND job_title NOT LIKE '%Manager%'
    AND job_title NOT LIKE '%Lead%'
    AND job_work_from_home = true
GROUP BY
    skills_dim.skill_id
ORDER BY
    demand_count DESC,
    avg_salary DESC
LIMIT 20;

--Using CTEs
WITH high_demand_skills AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
    INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_title NOT LIKE '%Senior%'
        AND job_title NOT LIKE '%Principal%'
        AND job_title NOT LIKE '%Director%'
        AND job_title NOT LIKE '%Manager%'
        AND job_title NOT LIKE '%Lead%'
        AND job_work_from_home = true
    GROUP BY skills_dim.skill_id
),

high_paying_skills AS (
    SELECT 
        skills_job_dim.skill_id,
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
    GROUP BY skills_job_dim.skill_id
)

SELECT
    high_demand_skills.skill_id,
    high_demand_skills.skills,
    demand_count,
    avg_salary
FROM high_demand_skills
INNER JOIN high_paying_skills ON high_paying_skills.skill_id = high_demand_skills.skill_id
ORDER BY
    demand_count DESC,
    avg_salary DESC
LIMIT 20;
