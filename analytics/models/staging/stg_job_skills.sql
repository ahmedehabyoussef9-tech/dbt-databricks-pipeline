WITH source AS (
    SELECT *
    FROM {{ source('jobs', 'raw_job_skills') }}
),

cleaned AS (
    SELECT
        TRIM(job_id) AS job_id,
        TRIM(skill_id) AS skill_id,
        NULLIF(TRIM(skill_keyword), '') AS skill_keyword

    FROM source
)

SELECT *
FROM cleaned