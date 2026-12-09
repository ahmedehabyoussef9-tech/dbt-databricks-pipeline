SELECT
    skill_id,
    COUNT(DISTINCT skill_keyword) AS keyword_variations,
    COUNT(*) AS total_rows,
    COLLECT_SET(skill_keyword) AS keywords
FROM dev.staging.stg_job_skills
GROUP BY skill_id
HAVING COUNT(DISTINCT skill_keyword) > 1
ORDER BY keyword_variations DESC, total_rows DESC;