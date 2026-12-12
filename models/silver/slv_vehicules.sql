-- Couche silver : une ligne par véhicule impliqué.

{% set codes = ['senc', 'catv', 'obs', 'obsm', 'choc', 'manv', 'motor'] %}

select
    {{ identifiant('Num_Acc') }} as num_acc,
    {{ identifiant('id_vehicule') }} as id_vehicule,
    annee_fichier as annee,
    trim(num_veh) as num_veh,
    {% for c in codes %}
    {{ code(c) }} as {{ c }},
    {% endfor %}
    try_cast(trim(occutc) as integer) as occupants_tc
from {{ ref('brz_vehicules') }}
