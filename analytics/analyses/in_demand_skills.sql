WITH job_postings AS (
    SELECT job_id FROM {{ ref('fct_job_postings') }}
    {% if var('job_title',none) %}
    WHERE search_term = '{{ var("job_title") }}'
    {% endif %}
),

bridge as (
    SELECT *
    FROM {{ ref('bridge_job_skills') }}
),

skills AS (
    SELECT *
    FROM {{ ref('dim_skill') }}
)

SELECT 
display_name, category, COUNT(DISTINCT job_id) AS demand_count,

ROUND(COUNT(DISTINCT job_id) / (select count(distinct job_id) from job_postings) * 100, 1) AS demand_percentage
FROM bridge
inner join skills using (skill_id)
inner join job_postings using (job_id)
group by display_name, category
order by demand_count desc 