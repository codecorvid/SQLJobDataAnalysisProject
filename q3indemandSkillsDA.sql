/*
    Question: What are the most in-demand skills for my role?
    Role: Data Analyst
    In-demand: most frequently appearing
*/

-- COUNT gives us frequency of each skill
--INNER JOIN job_postings_fact table to associate jobs with those skills
-- to allow filtering for specific jobs, locations, etc
-- while ignoring jobs that have no skills listed with them
WITH jobs_per_skill AS (
SELECT
    skills_job_dim.skill_id,
    COUNT(*) AS skill_count
FROM
    skills_job_dim
INNER JOIN job_postings_fact ON job_postings_fact.job_id = skills_job_dim.job_id
WHERE job_title_short = 'Data Analyst'
    AND job_title NOT LIKE '%Senior%'
    AND job_title NOT LIKE '%Principal%'
    AND job_title NOT LIKE '%Director%'
    AND job_title NOT LIKE '%Manager%'
    AND job_title NOT LIKE '%Lead%'
    AND job_location = 'Anywhere'
GROUP BY skills_job_dim.skill_id)

--LEFT JOIN skills_dim to get the names of the skills
SELECT 
    jobs_per_skill.*,
    skills
FROM jobs_per_skill
LEFT JOIN skills_dim ON skills_dim.skill_id = jobs_per_skill.skill_id
ORDER BY skill_count DESC;