# Data Job Analysis with SQL

A PostgreSQL project for exploring data job postings and identifying salary trends, in-demand skills, and the most valuable skills for data analyst roles.

The project loads job posting data from CSV files, organizes it into a relational database, and answers five focused career-analysis questions with SQL.

## Key Questions

1. What are the 10 highest-paying remote data analyst jobs?
2. Which skills are required by the highest-paying data analyst roles?
3. Which skills are most in demand for data analyst jobs?
4. Which skills have the highest average salaries?
5. Which skills combine strong demand with competitive pay?

## Data Source

The raw CSV dataset (~168 MB) is excluded from this repository to stay within GitHub's file size limits.

1. Extract `csv_files.zip` into the project root as `csv_files/`.
2. Run the setup scripts in `sql_queries/` in order:
   - `create_database.sql`
   - `create_table.sql`
   - `load_data.sql`

## Dataset

The project uses four CSV datasets:

| File                              | Description                                               |
| --------------------------------- | --------------------------------------------------------- |
| `csv_files/company_dim.csv`       | Company IDs and company profile information               |
| `csv_files/job_postings_fact.csv` | Job postings, locations, employment details, and salaries |
| `csv_files/skills_dim.csv`        | Skill IDs, names, and skill categories                    |
| `csv_files/skills_job_dim.csv`    | Many-to-many mapping between jobs and skills              |

## Database Schema

The database is named `data_jobs_db`.

```text
company_dim
  company_id (PK)
  name
  link
  link_google
  thumbnail

skills_dim
  skill_id (PK)
  skills
  type

job_postings_fact
  job_id (PK)
  company_id (FK -> company_dim.company_id)
  job_title_short
  job_title
  job_location
  job_via
  job_schedule_type
  job_work_from_home
  search_location
  job_posted_date
  job_no_degree_mention
  job_health_insurance
  job_country
  salary_rate
  salary_year_avg
  salary_hour_avg

skills_job_dim
  job_id (FK -> job_postings_fact.job_id)
  skill_id (FK -> skills_dim.skill_id)
```

`skills_job_dim` uses a composite primary key consisting of `job_id` and `skill_id`.

## Technologies

- PostgreSQL
- SQL
- CSV data

## Analysis Files

| Query                                                                              | Question answered                                                                 |
| ---------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| [`project_sql/01_top_paying_jobs.sql`](project_sql/01_top_paying_jobs.sql)         | Finds the 10 highest-paying postings for Data Analyst roles located in `Anywhere` |
| [`project_sql/02_top_paying_skills.sql`](project_sql/02_top_paying_skills.sql)     | Lists skills associated with the 10 highest-paying Data Analyst roles             |
| [`project_sql/03_top_demanded_skills.sql`](project_sql/03_top_demanded_skills.sql) | Counts the five most frequently requested Data Analyst skills                     |
| [`project_sql/04_top_paying_skills.sql`](project_sql/04_top_paying_skills.sql)     | Calculates average salaries for the top 25 Data Analyst skills                    |
| [`project_sql/05_most_optimal_skills.sql`](project_sql/05_most_optimal_skills.sql) | Finds skills with both demand and above-average salary data                       |

## Example Findings

The included query results show:

- SQL is the most in-demand skill, appearing in 24,099 Data Analyst postings.
- Excel, Python, Tableau, and Power BI are also among the top five in-demand skills.
- Golang has the highest average salary among the 25 listed skills, at approximately $145,000.
- Skills such as SQL, Python, Tableau, AWS, Azure, Snowflake, and Looker combine meaningful demand with strong average salary levels.
- In the optimal-skills result set, SQL has the highest demand with 848 postings in the salary-filtered analysis.

The exact results may vary if the CSV data is updated or the SQL filters are changed.

## Project Structure

```
└── 📁data-job-analysis-sql
    └── 📁.vscode
        ├── settings.json
    └── 📁csv_files
        ├── company_dim.csv
        ├── job_postings_fact.csv
        ├── skills_dim.csv
        ├── skills_job_dim.csv
    └── 📁project_sql
        ├── 01_top_paying_jobs.sql
        ├── 02_top_paying_skills.sql
        ├── 03_top_demanded_skills.sql
        ├── 04_top_paying_skills.sql
        ├── 05_most_optimal_skills.sql
    └── 📁sql_queries
        ├── create_database.sql
        ├── create_table.sql
        ├── load_data.sql
    ├── .gitignore
    ├── LICENSE
    └── README.md
```

## SQL Concepts Used

- Database and table creation
- Primary and foreign keys
- Many-to-many relationships
- Inner and left joins
- Common table expressions
- Aggregate functions
- Filtering and sorting
- Grouping
- Result limits

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
