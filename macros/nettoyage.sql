{# Variable codée : texte -> entier, le code -1 ("non renseigné") devient null #}
{% macro code(colonne) -%}
    nullif(try_cast(trim({{ colonne }}) as integer), -1)
{%- endmacro %}


{# Nombre décimal écrit à la française ("48,8566") -> double #}
{% macro decimal_fr(colonne) -%}
    {# TODO partie 3 : remplacer la virgule par un point, puis convertir en double.
       Fonctions utiles : trim(), replace(), try_cast(... as double) #}
    null
{%- endmacro %}


{# Identifiant écrit avec des espaces ("155 781 758") -> entier #}
{% macro identifiant(colonne) -%}
    try_cast(regexp_replace({{ colonne }}, '[^0-9]', '', 'g') as bigint)
{%- endmacro %}
