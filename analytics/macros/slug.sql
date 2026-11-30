{%macro slug(text) -%}
{{ text | lower | replace(' ', '_') }}
{%- endmacro %}