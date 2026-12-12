-- TODO 9 : part des usagers tués ou hospitalisés selon la luminosité et la catégorie de route.
-- Colonnes attendues : luminosite, categorie_route, nb_usagers, nb_tues, pct_tues_ou_hospitalises
-- Écarter les combinaisons de moins de 30 usagers (HAVING).

select
    luminosite,
    count(*) as nb_usagers
from {{ ref('fct_usagers_accidents') }}
group by luminosite
