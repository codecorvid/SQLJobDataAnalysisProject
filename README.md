# Introduction
This project looks into the data job market! Focusing on (Non-Senior) Data Analyst roles, I explore top-paying jobs, desired skills, and where they meet (high demand and high paying skills)

- Dataset provided by Luke Barousse at /https://www.lukebarousse.com/sql

# Background
This project comes from Luke Barousse's Data Analyst Bootcamp (the 35+ hour video :] ). It combines the SQL skills learned throughout the bootcamp with a dataset that can give real-world insights.

The main goal for this project was to find optimal jobs tailored to the individual doing the project. This includes customizing job title, location, salary, etc.

Below is the Schema for the database
![JobDataSchema](assets/SQLCourseJobSchema.png)

### The Questions To Answer
1. What are the top-paying non-senior data analyst jobs?
2. What skills are required for these jobs?
3. What are the most in-demand skills for data analysis?
4. What skills get the highest pay in data analysis?
5. What are the most optimal skills to learn?

# Tools Used
Several tools were used for this project:
- **SQL:** The backbone of the analysis, SQL was used to query the database and gain insights for the questions
- **PostgreSQL:** The chosen database management system to handle the job posting data
- **VSCode/Visual Studio Code:** The code editor to execute SQL queries
- **Github:** The version control system to manage project development, and to share the scripts and analysis
- **LibreOffice Calc:** The spreadsheet software used to create data visualizations

# The Analysis
Each query in this project was aimed at answering the above 5 questions. Here was the approach used for each:

### 1. Top Paying Non-Senior Data Analyst Jobs
To find the highest paying jobs, the data was filtered by average yearly salary and location, focusing on remote roles.

```sql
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
```

A query searching for jobs in specific US states was also executed and would be done by simply changing
```sql
AND job_location = 'Anywhere'
```
to this (with any state abbreviation):
```sql
AND (job_location LIKE '%CA' OR job_location LIKE '%NY')
```

- Note: Queries filtering for specific US states were done for each of the 5 questions, but will not be shown as they are essentially identical to the remote-location queries

#### The Results
![Top Paying Jobs Chart](assets/topPayingJobChart.png)
- The results of the top 10 highest paying jobs show a wide range in salary. The minimum being $157500, the maximum being $650000, with the average at $227092.30. The job titles are rather consistent with most simply being called "Data Analyst".

### 2. Skills Needed for the Above Jobs
To find what skills were needed for the jobs found in Q1, the query from Q1 was mostly reused with the addition of joining the skills tables. This was done to see which skills are associated with these high paying jobs.

```sql
WITH top_paying_remote AS(
    SELECT 
        job_id,
        job_title,
        company_dim.name AS company_name,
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
    LIMIT 10
    )

SELECT 
    top_paying_remote.*,
    skills_dim.skills
FROM top_paying_remote
INNER JOIN skills_job_dim ON skills_job_dim.job_id = top_paying_remote.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
ORDER BY
    salary_year_avg DESC;
```

#### The Results
![Most Frequently Appearing Skills](assets/skillFreqChart.png)
- The results show that SQL, Python, R, and Tableau appear most frequently in these high paying jobs. SQL is most frequent above the rest at 7 appearences with more specific tools trailing behind, appearing just once.

### 3. Most In-Demand Skills for Non-Senior Data Analyst Roles


### 4. Highest Paying Skills in Data Analytics


### 5. Most Optimal Skills for Data Analytics



# What I Learned

# Conclusion
