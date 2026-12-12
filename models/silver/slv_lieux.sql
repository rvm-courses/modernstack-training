-- Couche silver : une ligne par accident pour la description de la route.

{% set codes = ['catr', 'circ', 'nbv', 'vosp', 'prof', 'plan', 'surf', 'infra', 'situ', 'vma'] %}

with source as (
    select * from {{ ref('brz_lieux') }}
),

nettoye as (
    select
        {{ identifiant('Num_Acc') }} as num_acc,
        annee_fichier as annee,
        trim(voie) as voie,
        {% for c in codes %}
        {{ code(c) }} as {{ c }},
        {% endfor %}
        nullif({{ decimal_fr('larrout') }}, -1) as largeur_route
    from source
)

select *
from nettoye
-- TODO 4 : après le premier `dbt build`, un test échoue sur ce modèle.
--          Trouver lequel et pourquoi, puis ne garder qu'une ligne par accident
--          avec QUALIFY row_number() over (partition by ... order by ...) = 1
