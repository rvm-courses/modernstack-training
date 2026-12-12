-- TODO 8 : indicateurs mensuels par département, à partir de fct_usagers_accidents.
-- Colonnes attendues : annee, mois, dep, nb_accidents (accidents distincts),
--                      nb_usagers, nb_tues, nb_hospitalises

select
    annee,
    mois,
    dep,
    count(*) as nb_usagers
from {{ ref('fct_usagers_accidents') }}
group by annee, mois, dep
