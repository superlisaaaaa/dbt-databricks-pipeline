WITH source AS (
    SELECT *
    FROM {{ source('jobs', 'raw_job_skills') }}

),

cleaned as (
    SELECT
        job_id,
        skill_id,
        TRIM(skill_keyword) AS skill_keyword
    FROM source
)

select * from cleaned