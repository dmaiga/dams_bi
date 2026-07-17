#!/bin/bash
# Exécuté une seule fois par l'image officielle postgres, uniquement quand le volume
# de données est vide (première création). Restaure le dump DAMS et crée le schéma bi_.
set -euo pipefail

DUMP_FILE="/input/dams_2026-07-12.dump"

echo "[01-restore] Restauration de ${DUMP_FILE} dans la base ${POSTGRES_DB}..."
pg_restore --no-owner --role="${POSTGRES_USER}" -d "${POSTGRES_DB}" "${DUMP_FILE}"

echo "[01-restore] Création du schéma bi_..."
psql -v ON_ERROR_STOP=1 -d "${POSTGRES_DB}" -c "CREATE SCHEMA IF NOT EXISTS bi_ AUTHORIZATION ${POSTGRES_USER};"

echo "[01-restore] Terminé."
