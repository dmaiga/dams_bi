# dbt — DAMS BI

Projet dbt Core ciblant le schéma `bi_` d'une base PostgreSQL contenant une copie de `public.core_*` (DAMS prod).

## Setup local

1. Créer un venv Python à la racine du repo : `python -m venv .venv`
2. `.venv/Scripts/pip install dbt-core dbt-postgres` (versions figées par `require-dbt-version` dans `dbt_project.yml`)
3. Copier `.env.example` → `.env` à la racine du repo, renseigner les vraies valeurs (jamais commitées)
4. Ajouter un profil `dams_bi` dans `~/.dbt/profiles.yml` lisant les identifiants via `env_var()` (voir exemple dans ce README ou dans l'historique du projet) — jamais de mot de passe en dur (ADR-007)
5. Restaurer une copie de la base source dans PostgreSQL local :
   ```bash
   createdb dams_dev
   pg_restore --no-owner -d dams_dev input/dams_2026-07-12.dump
   ```
6. Depuis `dbt/`, charger les variables d'env puis valider :
   ```bash
   set -a && source ../.env && set +a
   dbt debug
   dbt deps
   dbt build
   ```

## Commandes courantes

```bash
dbt build                 # run + test complet
dbt run --select staging  # uniquement les modèles staging
dbt test                  # uniquement les tests
dbt docs generate && dbt docs serve
```

## Conventions

- **Staging** (`models/staging/`) : 1:1 avec la source, cast uniquement, pas de logique métier. Filtre `est_supprime = false` où la colonne existe.
- **Marts** (`models/marts/`) : dimensions (`dim_*`) et faits (`fct_*`). Toute jointure multi-hop ou dérivation métier vit ici, jamais en staging.
- **Schéma unique `bi_`** pour tout (staging + marts) — voir `macros/generate_schema_name.sql`.
- Écarts connus entre le modèle documenté et le comportement réel de DAMS : voir `../architecte/REFERENCE_TECHNIQUE_BI.md` et `../chef_projet/RISQUES.md` (R9–R14).
