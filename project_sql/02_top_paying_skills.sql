/*
Question: What skills are required for top-paying data analyst roles?
*/

with top_paying_jobs as (
    SELECT
        job_id,
        job_title,  
        salary_year_avg,
        c.name as company_name
    from
        job_postings_fact
    left join
        company_dim c using (company_id)
    where
        job_location = 'Anywhere' and
        job_title = 'Data Analyst' and
        salary_year_avg is not null 
    order by
        salary_year_avg desc
    limit 10
)

select skills,top_paying_jobs.*
from top_paying_jobs
inner join  skills_job_dim using (job_id)
inner join skills_dim using (skill_id)
order by salary_year_avg desc
limit 25;

/*
Result:
"skills","job_id","job_title","salary_year_avg","company_name"
"sql",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"python",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"r",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"sas",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"matlab",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"pandas",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"tableau",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"looker",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"sas",712473,"Data Analyst","165000.0","Get It Recruit - Information Technology"
"python",1246069,"Data Analyst","165000.0","Plexus Resource Solutions"
"mysql",1246069,"Data Analyst","165000.0","Plexus Resource Solutions"
"aws",1246069,"Data Analyst","165000.0","Plexus Resource Solutions"
"sql",456042,"Data Analyst","151500.0","Get It Recruit - Healthcare"
"python",456042,"Data Analyst","151500.0","Get It Recruit - Healthcare"
"r",456042,"Data Analyst","151500.0","Get It Recruit - Healthcare"
"sql",479485,"Data Analyst","145000.0","Level"
"python",479485,"Data Analyst","145000.0","Level"
"r",479485,"Data Analyst","145000.0","Level"
"golang",479485,"Data Analyst","145000.0","Level"
"elasticsearch",479485,"Data Analyst","145000.0","Level"
"aws",479485,"Data Analyst","145000.0","Level"
"bigquery",479485,"Data Analyst","145000.0","Level"
"gcp",479485,"Data Analyst","145000.0","Level"
"pandas",479485,"Data Analyst","145000.0","Level"
"scikit-learn",479485,"Data Analyst","145000.0","Level"
*/