/* 
Question: What are the most in-demand skills in data analyst jobs ?
- Inner join job_postings table with skills_dim table
- Identify the 5 most in-demand skills for data analyst job postings
*/

select skills, count(job_id) as demand_count
from
    job_postings_fact
join
    skills_job_dim using (job_id)
join 
    skills_dim using (skill_id)
where 
    job_title = 'Data Analyst'
group by 
    skills
order by
    demand_count desc
limit 5;

/*
Result:

"skills","demand_count"
"sql","24099"
"excel","15154"
"python","14246"
"tableau","12112"
"power bi","10156"

*/