{% set extension_keywords = [
    "No degree mentioned",
    "Health insurance",
    "Dental insurance",
    "Paid time off"] 
%}

WITH source as (
select * 
from {{ source('jobs', 'raw_job_postings') }}
where error is not TRUE),

cleaned as(

select 
job_id,
job_title, 
TRIM(company_name) AS company_name,
job_location,
REGEXP_REPLACE(job_via, '^via', '') AS job_via,
job_posted_at,
job_salary,
job_schedule_type,
job_work_from_home,
job_extensions_raw, 
job_detected_extensions_raw,
search_time AS search_at,
search_date,
search_term,
search_location,
{% for keyword in extension_keywords -%}
ARRAY_CONTAINS(
    FROM_JSON(job_extensions_raw,'array<string>') ,
    '{{ keyword | replace("'", "''") }}')
    AS has_{{slugify(keyword)}}
{{- "," if not loop.last}} 
{%- endfor %}
from source)

select * from cleaned