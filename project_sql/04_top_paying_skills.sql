/*
Question: What is the top skills based on salary for a data analyst?
- We will find the average salary for each skills and then give the top 25 highest average salary skills
- We will join the job_postings_fact and skills_dim tables using the skills_job_dim
*/

select skills, round(avg(salary_year_avg),2) as average_salary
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
    skills
order by
    average_salary desc
limit 25

/*
Result:
"skills","average_salary"
"golang","145000.00"
"redis","128500.00"
"elasticsearch","118000.00"
"dynamodb","115000.00"
"pytorch","112500.00"
"tensorflow","112500.00"
"bitbucket","111175.00"
"npm","111175.00"
"unify","111175.00"
"scikit-learn","108882.81"
"jupyter","105605.56"
"mongo","104625.00"
"kafka","104529.17"
"airflow","104342.11"
"ssis","104322.27"
"ibm cloud","104083.33"
"qlik","102120.45"
"cassandra","101250.00"
"nosql","100750.31"
"chef","100500.00"
"swift","100250.00"
"keras","100000.00"
"puppet","100000.00"
"chainer","100000.00"
"mxnet","100000.00"
*/