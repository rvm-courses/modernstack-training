-- Couche silver : une ligne par accident, colonnes typées et nettoyées.

{% set codes = ['lum', 'agg', 'atm', 'col'] %}

with source as (
    select * from {{ ref('brz_caracteristiques') }}
),

nettoye as (
    select
        -- TODO 1 : la clé s'appelle Accident_Id dans le fichier 2022 et Num_Acc ailleurs.
        --          Construire une seule colonne avec coalesce() avant d'appliquer identifiant().
        {{ identifiant('Num_Acc') }} as num_acc,
        annee_fichier as annee,

        -- TODO 2 : construire date_heure (timestamp) à partir de an, mois, jour et hrmn.
        --          Indice : try_strptime(texte, '%Y-%m-%d %H:%M')
        null::timestamp as date_heure,

        upper(trim(dep)) as dep,
        trim(com) as com,

        -- TODO 3 : appliquer la macro code() à toutes les colonnes de la liste codes
        --          avec une boucle Jinja {% raw %}{% for c in codes %} ... {% endfor %}{% endraw %}
        {{ code('lum') }} as lum,

        {{ code('"int"') }} as intersection,
        trim(adr) as adresse,
        {{ decimal_fr('lat') }} as latitude,
        {{ decimal_fr('long') }} as longitude
    from source
)

select
    *,
    hour(date_heure) as heure,
    isodow(date_heure) as jour_semaine  -- 1 = lundi ... 7 = dimanche
from nettoye
