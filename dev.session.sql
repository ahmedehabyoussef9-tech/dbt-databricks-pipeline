SELECT
    search_term,
    COUNT(*) AS postings
FROM dev.staging.stg_job_postings
GROUP BY search_term
ORDER BY postings DESC;