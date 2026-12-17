--create company_dim table
create table if not exists company_dim (
    company_id int primary key,
    name text,
    link text,
    link_google text,
    thumbnail text
);

--create skills_dim table
create table skills_dim (
    skill_id int primary key,
    skills text,
    type text
);

--create job_postings_fact table
create table job_postings_fact (
    job_id int primary key,
    company_id int,
    job_title_short varchar(255),
    job_title text,
    job_location text,
    job_via text,
    job_schedule_type text,
    job_work_from_home boolean,
    search_location text,
    job_posted_date timestamp,
    job_no_degree_mention boolean,
    job_health_insurance boolean,
    job_country text,
    salary_rate text,
    salary_year_avg numeric,
    salary_hour_avg numeric,
    foreign key (company_id) references company_dim(company_id)
);

--create skills_job_dim table with  composite primary key
create table skills_job_dim (
    job_id int,
    skill_id int,
    primary key (job_id, skill_id),
    foreign key (job_id) references job_postings_fact (job_id),
    foreign key (skill_id) references skills_dim (skill_id)
);

