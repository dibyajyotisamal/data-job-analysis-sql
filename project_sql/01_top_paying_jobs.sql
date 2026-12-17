/*
Question: What are the 10 top-paying remote data analyst jobs available ?
*/

SELECT
    job_id,
    c.name as company_name,
    job_title, 
    job_location, 
    job_schedule_type,  
    salary_year_avg, 
    job_posted_date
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
limit 10;

/*
Result:
"job_id","company_name","job_title","job_location","job_schedule_type","salary_year_avg","job_posted_date"
226942,"Mantys","Data Analyst","Anywhere","Full-time","650000.0","2023-02-20 15:13:33"
1246069,"Plexus Resource Solutions","Data Analyst","Anywhere","Full-time","165000.0","2023-12-08 09:16:37"
712473,"Get It Recruit - Information Technology","Data Analyst","Anywhere","Full-time","165000.0","2023-08-14 16:01:19"
456042,"Get It Recruit - Healthcare","Data Analyst","Anywhere","Full-time","151500.0","2023-09-25 10:59:56"
479485,"Level","Data Analyst","Anywhere","Full-time","145000.0","2023-03-15 16:59:55"
405581,"CyberCoders","Data Analyst","Anywhere","Full-time","145000.0","2023-05-01 13:00:20"
1090975,"Uber","Data Analyst","Anywhere","Full-time","140500.0","2023-03-24 07:06:43"
1482852,"Overmind","Data Analyst","Anywhere","Full-time","138500.0","2023-11-23 12:38:59"
479965,"InvestM Technology LLC","Data Analyst","Anywhere","Full-time","135000.0","2023-02-26 01:04:44"
1326467,"EPIC Brokers","Data Analyst","Anywhere","Full-time","135000.0","2023-06-26 17:00:18"
*/