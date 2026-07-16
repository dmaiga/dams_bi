# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Nature du dépôt

Ce dépôt est un **Engineering OS** : de la documentation-as-code, **pas encore de code applicatif**. Il spécifie une future plateforme Business Intelligence pour les opérations de distribution DAMS (Bamako, Mali). Le code (`dbt/`, `bi/queries/`, `bi/tests/`, le `.drawio`) est décrit dans `STRUCTURE_DOSSIERS.md` comme cible mais **n'existe pas encore** — ne pas supposer qu'il est présent.

- **KPI central du projet** : la **rentabilité nette** = `∑(CA) − ∑(coût_achat) − ∑(salaires) − ∑(dépenses)`. C'est la raison d'être de tout le projet ; garder cet objectif en tête pour toute décision de modélisation ou de KPI.
- **Stack cible** : PostgreSQL (schéma `bi_`) + dbt Core + Metabase, contrainte **coût 0 €**. Toute proposition d'outil payant doit être justifiée contre cette contrainte.
- **Scope MVP** : 5 dashboards, ~25 KPI, période 01/01–30/06 2026.

## Organisation (documentation par rôle)

Les docs sont rangées **par responsabilité**, chaque rôle édite son dossier. Avant de modifier un fichier, respecter cette propriété :

| Dossier | Rôle propriétaire | Contenu |
|---------|-------------------|---------|
| `owner/` | Product Owner | Vision, Backlog, Roadmap |
| `architecte/` | Data Architect | ADR (04), Architecture (05), Flux paiement, améliorations ERP |
| `bi/` | BI Developer | Dictionnaires KPI (technique + métier), Dashboard Catalog |
| `chef_projet/` | Chef de Projet | DoD (09), Planning, Risques |
| `shared/` | Tout le monde (lecture) | Index, Glossaire, synthèses |
| `rules/` | — | Conventions (Git, profil owner) |
| `sprints/` | Chef de Projet | Découpage du MVP en 4 sprints (backlog, plan, DoD, gate, rétro par sprint) |

Point d'entrée : `README.md` → `shared/INDEX.md`. Le calendrier détaillé du MVP vit dans `sprints/` (pas dans `chef_projet/PLANNING.md`, qui reste une vue d'ensemble).

### Règle de cohérence critique

Le **Dictionnaire KPI existe en deux versions synchronisées** : `bi/07_Dictionnaire_KPI_Technique.md` (formules SQL, sources dbt) et `bi/07_Dictionnaire_KPI_Metier.md` (langage courant pour la Direction). **Toute modification d'un KPI doit mettre à jour les deux**, plus `bi/08_Dashboard_Catalog.md` si un dashboard est impacté.

## Modèle de données (schéma en étoile)

Décrit en détail dans `architecte/05_Architecture.md`. Lineage : DAMS Prod (Django/PG, tables `core.*`) → dbt `staging/` (`stg_*`) → `marts/` (`dim_*` puis `fct_*`) → vues d'agrégats (`vw_*`) → Metabase.

- **Facts** : `fct_ventes` (cœur), `fct_salaires`, `fct_depenses`, `fct_stocks`, `fct_paiements_fournisseur`.
- **Dimensions** : `dim_agent` (avec `type_agent` : terrain/gros/superviseur/rot), `dim_superviseur`, `dim_produit`, `dim_fournisseur`, `dim_temps`.
- Le circuit financier (vente → recouvrement agent → superviseur → ROT → banque/dépenses, plus le flux paie) est détaillé dans `architecte/FLUX_PAIEMENT.md`. Le vocabulaire métier (agent, superviseur, ROT…) est dans `shared/GLOSSAIRE.md` — le consulter avant d'interpréter un terme.

## Commandes

Pas de build/test/lint : dépôt Markdown. Les seules commandes concernent la future stack dbt (à exécuter une fois `dbt/` créé) :

```bash
dbt run --profiles-dir ~/.dbt --select bi_   # transformation, cible schéma bi_
```
Refresh prévu chaque nuit à 23h00 (Mali) via cron sur la VM de prod. Rollback sans impact sur DAMS car isolé dans le schéma `bi_`.

## Conventions Git (rules/GIT.md)

- **Commits en français**, format `type(module): résumé` avec corps en puces et une ligne `But : impact métier`.
- Types : `feat`, `fix`, `refactor`, `docs`.
- **Commits orientés métier, pas orientés fichiers** : privilégier `feat(paie): automatisation du calcul des incentives` à `update(models,views,templates)`. Un commit = une évolution cohérente/terminée, pas chaque modification.
- L'historique Git est traité comme **source documentaire** servant à générer les rapports d'activité (hebdo/mensuel/annuel) — conserver assez de détail pour ça.

## Posture attendue (rules/ABOUT-ME.md)

L'owner (Mahamane Daouda Maïga, Assistant Data/Informatique) demande explicitement un regard **critique et non complaisant** : ne pas valider automatiquement les idées, challenger les hypothèses avec des arguments techniques/métier, exposer les compromis de chaque option plutôt que des réponses binaires.
