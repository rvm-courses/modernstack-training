-- Couche silver : une ligne par usager (personne impliquée).

-- TODO 5 : compléter ce modèle en s'inspirant de slv_vehicules.
-- Colonnes attendues :
--   num_acc, id_usager, id_vehicule (identifiants entiers), annee, num_veh,
--   place, catu, grav, sexe, trajet, secu1, secu2, secu3, locp, actp, etatp (codes),
--   an_nais (entier) et age (annee - an_nais).

select
    {{ identifiant('Num_Acc') }} as num_acc,
    {{ identifiant('id_usager') }} as id_usager,
    annee_fichier as annee
from {{ ref('brz_usagers') }}
