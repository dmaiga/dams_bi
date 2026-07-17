FROM python:3.12-slim

# Versions alignées sur celles installées en Sprint 1 (venv local) — pas de dérive
# silencieuse entre l'environnement conteneurisé et l'environnement de référence.
RUN pip install --no-cache-dir dbt-core==1.12.* dbt-postgres==1.11.*

WORKDIR /usr/app/dbt
COPY dbt/ .

ENV DBT_PROFILES_DIR=/usr/app/dbt

ENTRYPOINT ["dbt"]
