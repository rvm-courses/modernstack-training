{#
  Par défaut, dbt préfixe les schémas personnalisés par le schéma cible (main_bronze, main_silver...).
  Cette macro garde le nom tel quel : bronze, silver, gold, referentiels.
#}
{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- if custom_schema_name is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}
