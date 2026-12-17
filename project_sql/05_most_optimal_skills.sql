/*
Question: What are the most optimal skills to learn (aka it's in high demand and a high-paying skill) ?
- Identify skills in high-demand and have high average salaries for Data Analyst roles
- We can compare the results with jobs in remote positions
*/

with skill_average_salary as (
    select skills_job_dim.skill_id, skills, round(avg(salary_year_avg),2) as average_salary
    from
        job_postings_fact
    join
        skills_job_dim using (job_id)
    join
        skills_dim using (skill_id)
    where
        job_title = 'Data Analyst' and
        salary_year_avg is not null
    group by
        skills_job_dim.skill_id, skills
), skills_indemand as (
    select skills_job_dim.skill_id, skills, count(skills_job_dim.job_id) as demand_count
    from
        job_postings_fact
    join
        skills_job_dim using (job_id)
    join 
        skills_dim using (skill_id)
    where 
        job_title = 'Data Analyst' and
        salary_year_avg is not null
    group by 
        skills_job_dim.skill_id, skills
)

select skills_indemand.skills, demand_count, average_salary
from
    skill_average_salary
join
    skills_indemand using (skill_id)
where 
    demand_count > 15
order by
    demand_count desc,
    average_salary desc
limit 25;

/*
Result:
"skills","demand_count","average_salary"
"sql","848","90043.52"
"excel","543","81310.45"
"python","493","93729.90"
"tableau","466","89541.50"
"power bi","324","87058.41"
"r","283","91856.09"
"powerpoint","111","82297.23"
"sas","105","85554.29"
"sas","105","85554.29"
"word","97","78620.55"
"aws","93","93722.25"
"azure","80","93224.37"
"sql server","78","91045.14"
"looker","74","97518.04"
"go","72","88439.64"
"flow","67","92885.03"
"oracle","62","91672.90"
"spss","62","80418.73"
"snowflake","59","98155.76"
"javascript","50","89362.41"
"outlook","47","78116.91"
"sharepoint","43","89515.23"
"ssrs","41","91846.95"
"vba","41","84688.02"
"sheets","41","78086.50"
*/