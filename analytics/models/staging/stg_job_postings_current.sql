{{config(
    materialized='ephemeral'
)}}

Select
*

from {{ref('stg_job_postings')}}
where job_title = 'Senior Data Engineer' and company_name = 'Fraser Health' 
and search_date <= cast('{{var('as_of',run_started_at)}}' as date)

qualify row_number() over (partition by job_id order by search_at desc) = 1