"""Ouvre l'interface web de DuckDB sur la base du projet, en lecture seule.

Usage : python scripts/explorer.py
Puis ouvrir le port 4213 (onglet PORTS de VS Code).
Arrêter avec Ctrl+C avant de relancer dbt : DuckDB n'accepte pas
qu'un autre programme écrive dans la base pendant qu'elle est ouverte.
"""
import time
import duckdb

con = duckdb.connect("ui_catalog.duckdb")
con.sql("ATTACH 'accidents.duckdb' AS accidents (READ_ONLY)")
con.sql("USE accidents")
con.sql("CALL start_ui_server()")
print("Interface DuckDB : http://localhost:4213  (Ctrl+C pour arrêter)")
try:
    while True:
        time.sleep(1)
except KeyboardInterrupt:
    con.sql("CALL stop_ui_server()")
    con.close()
