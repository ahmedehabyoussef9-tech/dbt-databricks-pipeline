WITH source AS (
    SELECT *
    FROM {{ source('jobs', 'raw_job_postings') }}
    WHERE error IS NOT TRUE
      AND job_id IS NOT NULL
),

cleaned AS (
    SELECT
        TRIM(job_id) AS job_id,
        NULLIF(TRIM(job_title), '') AS job_title,
        NULLIF(TRIM(company_name), '') AS company_name,
        NULLIF(TRIM(job_location), '') AS job_location,

        NULLIF(
            TRIM(REGEXP_REPLACE(job_via, '(?i)^via\\s+', '')),
            ''
        ) AS job_via,

        job_posted_at,
        job_salary,
        job_schedule_type,
        job_work_from_home,

        job_extensions_raw,

        search_time AS searched_at,
        search_date,
        search_term,
        search_location

    FROM source
)

SELECT *
FROM cleaned