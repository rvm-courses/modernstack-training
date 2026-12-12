-- Couche gold : une ligne par usager, avec le contexte de l'accident, de la route et du véhicule.

with usagers as (select * from {{ ref('slv_usagers') }}),
accidents as (select * from {{ ref('slv_accidents') }}),
lieux as (select * from {{ ref('slv_lieux') }}),
vehicules as (select * from {{ ref('slv_vehicules') }}),

gravite as (select * from {{ ref('ref_gravite') }}),
luminosite as (select * from {{ ref('ref_luminosite') }}),
meteo as (select * from {{ ref('ref_meteo') }}),
categorie_route as (select * from {{ ref('ref_categorie_route') }}),
categorie_vehicule as (select * from {{ ref('ref_categorie_vehicule') }})

select
    -- identifiants
    u.num_acc,
    u.id_usager,
    u.annee,

    -- accident
    a.date_heure,
    month(a.date_heure) as mois,
    a.heure,
    a.jour_semaine,
    a.dep,
    a.agg = 2 as en_agglomeration,
    lum.libelle as luminosite,

    -- TODO 6 : ajouter meteo, categorie_route, vma, categorie_vehicule et groupe_vehicule

    -- usager
    u.catu,
    case u.sexe when 1 then 'Homme' when 2 then 'Femme' end as sexe,
    u.age,
    g.libelle as gravite

    -- TODO 7 : ajouter deux booléens, est_tue et est_tue_ou_hospitalise

from usagers as u
inner join accidents as a on a.num_acc = u.num_acc  -- écarte les usagers sans accident
left join gravite as g on g.code = u.grav
left join luminosite as lum on lum.code = a.lum
-- TODO 6 (suite) : jointures avec lieux, vehicules, meteo, categorie_route et categorie_vehicule
