SELECT
    COUNT(*) AS total_records,
    COUNT(job_id) AS records_with_job_id,
    COUNT(*) - COUNT(job_id) AS records_without_job_id,
    SUM(CASE WHEN error = true THEN 1 ELSE 0 END) AS error_records
FROM raw.jobs.raw_job_postings;

# 
SELECT
    error,
    COUNT(*) AS records
FROM raw.jobs.raw_job_postings
WHERE job_id IS NULL
GROUP BY error;

# B. Check whether records have duplicate job IDs:
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT job_id) AS unique_job_ids
FROM raw.jobs.raw_job_postings
WHERE job_id IS NOT NULL;

# Investigate salary coverage among actual postings:
SELECT
    COUNT(*) AS total_postings,
    COUNT(job_salary) AS postings_with_salary,
    COUNT(*) - COUNT(job_salary) AS postings_without_salary
FROM raw.jobs.raw_job_postings
WHERE job_id IS NOT NULL