
{% set roles = dbt_utils.get_column_values(table=ref('stg_job_postings'), column='search_term') -%}

SELECT
    search_term,
    COUNT(*) AS postings
FROM {{ ref('stg_job_postings') }}
WHERE search_term IN (
    {% for role in roles %}
        '{{ role }}'{% if not loop.last %},{% endif %}
    {% endfor %}
)
GROUP BY search_term
ORDER BY postings DESC


