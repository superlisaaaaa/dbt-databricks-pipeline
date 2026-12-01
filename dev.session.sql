SELECT 
  search_term, count(*) as postings
  from dev.default_staging.stg_job_postings

where search_term = '{{ role }}' 
group by search_term