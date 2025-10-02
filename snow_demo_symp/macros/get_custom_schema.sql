{% macro custom__generate_schema_name(custom_schema_name, node) -%}

    {%- set default_schema = target.schema -%}
    {%- set prefix = target.name -%}

    {%- if target.name in ( 'dev' ) and custom_schema_name is not none  -%}

        {{ default_schema }}_{{ custom_schema_name | trim }}

    {%- elif target.name in ('test','prod') and custom_schema_name is not none  -%}

        {{ custom_schema_name | trim }}

    {%- else -%}

        {{ default__generate_schema_name(custom_schema_name, node) }}

    {%- endif -%}

{%- endmacro %}

--https://docs.getdbt.com/docs/building-a-dbt-project/building-models/using-custom-schemas#an-alternative-pattern-for-generating-schema-names
{% macro generate_schema_name(custom_schema_name, node) -%}
    {{ custom__generate_schema_name(custom_schema_name, node) }}
{%- endmacro %}