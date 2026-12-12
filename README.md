# TP Modern Data Stack : dbt + DuckDB

Construction d'un pipeline analytique en architecture médaillon (bronze, silver, gold)
sur les accidents corporels de la circulation routière (fichiers BAAC de l'ONISR, data.gouv.fr).

## Démarrer

**Avec GitHub Codespaces (recommandé)**

1. Cliquer sur **Use this template → Create a new repository** pour créer votre copie, sur votre compte personnel.
2. Dans votre copie : **Code → Codespaces → Create codespace on main**.
3. Attendre la fin de l'installation (2 à 3 minutes) : dbt, DuckDB et les données 2022 à 2024 sont installés automatiquement.
4. Dans le terminal : `dbt debug`

**En local**

```bash
python -m venv .venv
source .venv/bin/activate          # Windows : .venv\Scripts\activate
pip install -r requirements.txt
bash scripts/telecharger_donnees.sh 2022 2023 2024
dbt debug
```

## Organisation du projet

```
data/raw/            fichiers CSV téléchargés (non versionnés)
seeds/               tables de libellés (gravité, luminosité, météo, routes, véhicules)
macros/              fonctions SQL réutilisables (nettoyage des codes, des décimaux, des identifiants)
models/bronze/       copie brute des fichiers, tout en texte
models/silver/       données typées, nettoyées, testées
models/gold/         table de faits et indicateurs prêts à l'analyse
tests/               tests personnalisés
output/              exports Parquet
```

## Commandes utiles

| Commande | Effet |
|---|---|
| `dbt seed` | charge les fichiers de `seeds/` |
| `dbt run` | construit les modèles |
| `dbt test` | lance les tests |
| `dbt build` | seed + run + test, dans l'ordre du graphe |
| `dbt run --select slv_accidents` | construit un seul modèle |
| `dbt run --select +fct_usagers_accidents` | construit un modèle et tout ce dont il dépend |
| `dbt show --select slv_accidents` | affiche les premières lignes d'un modèle |
| `dbt show --inline "select count(*) from {{ ref('slv_accidents') }}"` | lance une requête |
| `dbt docs generate && dbt docs serve --port 8080` | documentation et graphe de lignage |
| `python scripts/explorer.py` | interface web de DuckDB (port 4213), à fermer avant de relancer dbt |

## Données

Bases de données annuelles des accidents corporels de la circulation routière, ONISR,
publiées sur data.gouv.fr sous Licence Ouverte. La documentation des variables
(« Description des bases de données annuelles ») est disponible sur la page du jeu de données.

## Utiliser DuckDB UI

Le script `explorer.py` dans le dossier `scripts/` lance l'interface graphique de DuckDB sur la base accidents.

Pour la lancer, exécuter la commande suivante depuis un shell :
```
python scripts/explorer.py
```

Ce script doit être interrompu avant de lancer des opérations avec dbt (ex. : `dbt run`), sous peine de conflit d'accès.

