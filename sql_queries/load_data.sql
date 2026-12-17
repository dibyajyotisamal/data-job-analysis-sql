copy company_dim 
from 'D:\github_proj\data-job-analysis-sql\csv_files\company_dim.csv'
with (format csv, header true);

copy skills_dim 
from 'D:\github_proj\data-job-analysis-sql\csv_files\skills_dim.csv'
with (format csv, header true);

copy job_postings_fact 
from 'D:\github_proj\data-job-analysis-sql\csv_files\job_postings_fact.csv'
with (format csv, header true);

copy skills_job_dim 
from 'D:\github_proj\data-job-analysis-sql\csv_files\skills_job_dim.csv'
with (format csv, header true);
