-- Couche bronze : copie fidèle du fichier source, tout en texte,
-- avec la trace de l'origine de chaque ligne.
select
    * exclude (filename),
    filename as fichier_source,
    cast(regexp_extract(filename, '_(\d{4})\.csv$', 1) as integer) as annee_fichier,
    current_timestamp as charge_le
from {{ source('baac', 'caracteristiques') }}
