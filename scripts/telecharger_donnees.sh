#!/usr/bin/env bash
# Télécharge les fichiers annuels BAAC (ONISR) depuis data.gouv.fr dans data/raw/
# Usage : bash scripts/telecharger_donnees.sh 2022 2023 2024
#         bash scripts/telecharger_donnees.sh 2025
set -euo pipefail

DEST="$(dirname "$0")/../data/raw"
mkdir -p "$DEST"

# Identifiants des ressources sur data.gouv.fr
# (jeu "Bases de données annuelles des accidents corporels de la circulation routière")
declare -A RES=(
  [caracteristiques_2022]=5fc299c0-4598-4c29-b74c-6a67b0cc27e7
  [lieux_2022]=a6ef711a-1f03-44cb-921a-0ce8ec975995
  [vehicules_2022]=c9742921-4427-41e5-81bc-f13af8bc31a0
  [usagers_2022]=62c20524-d442-46f5-bfd8-982c59763ec8
  [caracteristiques_2023]=104dbb32-704f-4e99-a71e-43563cb604f2
  [lieux_2023]=8bef19bf-a5e4-46b3-b5f9-a145da4686bc
  [vehicules_2023]=146a42f5-19f0-4b3e-a887-5cd8fbef057b
  [usagers_2023]=68848e2a-28dd-4efc-9d5f-d512f7dbe66f
  [caracteristiques_2024]=83f0fb0e-e0ef-47fe-93dd-9aaee851674a
  [lieux_2024]=228b3cda-fdfb-4677-bd54-ab2107028d2d
  [vehicules_2024]=fd30513c-6b11-4a56-b6dc-5ac87728794b
  [usagers_2024]=f57b1f58-386d-4048-8f78-2ebe435df868
  [caracteristiques_2025]=e5a1c21d-17cb-4ee0-b85f-8e34aba4d309
  [lieux_2025]=29db11b7-dad2-480f-943d-725ffdeb9a27
  [vehicules_2025]=58ba05bf-661d-4c59-b504-3d77336ccb8f
  [usagers_2025]=513b5a4a-20cc-4ee2-a0c8-5e5a82ad69a4
)

ANNEES=("$@")
if [ ${#ANNEES[@]} -eq 0 ]; then ANNEES=(2022 2023 2024); fi

for annee in "${ANNEES[@]}"; do
  for table in caracteristiques lieux vehicules usagers; do
    cle="${table}_${annee}"
    id="${RES[$cle]:-}"
    if [ -z "$id" ]; then echo "Pas de fichier connu pour $cle" >&2; exit 1; fi
    cible="$DEST/${cle}.csv"
    if [ -s "$cible" ]; then echo "déjà présent : $cible"; continue; fi
    echo "téléchargement : $cle"
    curl -fsSL "https://www.data.gouv.fr/fr/datasets/r/${id}" -o "$cible"
  done
done
ls -lh "$DEST"
