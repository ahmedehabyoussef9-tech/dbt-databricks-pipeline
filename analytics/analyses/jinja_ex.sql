
{% set roles = ['data engineer', 'data analyst', 'data scientist'] -%}

SELECT
    search_term,
    COUNT(*) AS postings
FROM {{ ref('stg_job_postings') }}
WHERE search_term IN (
    {% for role in roles %}
        '{{ role | title }}'{% if not loop.last %},{% endif %}
    {% endfor %}
)
GROUP BY search_term
ORDER BY postings DESC


