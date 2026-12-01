{% set roles = dbt_utils.get_column_values(
    table=ref('stg_job_postings'),
    column='search_term',
    default=[]
) %}

{% for role in roles -%}
SELECT 
  search_term, count(*) as postings
  from {{ ref('stg_job_postings') }}

where search_term = '{{ role | replace("'", "''") }}'
group by search_term
{{ "UNION ALL" if not loop.last }}
{% endfor %}  

