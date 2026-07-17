# Sprint 2 — Dimensions + Dashboards v1 (12–18 juillet 2026)

> ℹ️ **Ajusté après Sprint 1 (17/07/2026).** Les dimensions sont déjà livrées (`dim_agent`, `dim_produit`, `dim_fournisseur`, `dim_temps`) — voir [sprints/SPRINT_1_Fondations.md](SPRINT_1_Fondations.md). **`dim_superviseur` séparée n'existe pas** : un superviseur est un `Agent` avec `type_agent='entrepot'` (confirmé [architecte/REFERENCE_TECHNIQUE_BI.md](../architecte/REFERENCE_TECHNIQUE_BI.md)) — les dashboards filtrent `dim_agent WHERE type_agent='entrepot'`, pas de table séparée à créer. Le jour "Lun 12" ci-dessous est donc libéré pour démarrer Metabase plus tôt.
>
> **Préalable ajouté avant le reste du sprint : conteneurisation (ADR-008).** Le projet (Postgres + dbt + scaffold Metabase) est désormais orchestré via `docker-compose.yml` à la racine — restauration du dump `input/*.dump` automatique et unique au premier démarrage du volume Postgres (`docker/postgres/init/01-restore.sh`), profil dbt versionné dans le repo (`dbt/profiles.yml`). Voir `dbt/README.md` pour les commandes. Décision associée : on ne touche pas au PostgreSQL de production (R15 mis à jour dans `chef_projet/RISQUES.md`) — le dump reste la source de données. Docker Desktop Windows s'étant montré instable, le développement se poursuit depuis WSL2 (R16) ; validation du `docker compose up`/`dbt build` en conteneur faite côté utilisateur, hors session agent.

**Objectif** : Metabase connecté + 5 dashboards v1 (requêtes < 2s). *(dimensions déjà faites en Sprint 1)*
**Jalon Roadmap** : G2 — *Dashboards v1 opérationnels*
**Owner sprint** : BI Dev (exécution) / Chef Projet (gate)

---

## Backlog du sprint

Voir détail complet dans [owner/02_Backlog.md](../owner/02_Backlog.md).

| # | Story | Priorité |
|---|-------|----------|
| S-003 | ~~Finalisation des 5 dimensions~~ | ✅ Fait Sprint 1 (4 dims — superviseur = `dim_agent` filtrée, pas de 5ᵉ table) |
| S-101 | CA, coût d'achat, marge brute du semestre (Dashboard 1) | 🔴 MUST |
| S-201 | Classement produits par marge (Dashboard 2) | 🔴 MUST |
| S-301 | CA et marge par superviseur (Dashboard 3) | 🔴 MUST |
| S-401 | Agents atteignant l'objectif 50kg/jour (Dashboard 4) | 🔴 MUST |
| S-501 | Valeur totale du stock immobilisé (Dashboard 5) | 🔴 MUST |

---

## Plan jour par jour

| Jour | Livrable | Owner | Validation |
|------|----------|-------|------------|
| Lun 12 | Metabase configuré (service déjà scaffoldé dans `docker-compose.yml`, ADR-008), connecté au schéma `bi_` du conteneur `postgres` | Architecte | BI Dev |
| Mar 13 – Mer 14 | 5 dashboards shells créés | BI Dev | Architecte |
| Jeu 15 – Ven 16 | 5 dashboards v1 avec visualisations de base (< 2s) | BI Dev | PO + Architecte |

---

## Definition of Done du sprint

Sous-ensemble de [chef_projet/09_Qualite_DoD.md](../chef_projet/09_Qualite_DoD.md) applicable — *pour une Dimension* et *pour un Dashboard Metabase (v1)* :

- [ ] Dimensions : table < 1k lignes, clé primaire simple, ≥ 3 colonnes descriptives
- [ ] Dashboard : au moins 5 visualisations (charts, tables, cards)
- [ ] Requêtes SQL optimisées : temps d'exécution < 2s
- [ ] Aucun NULL anormal affiché (ou justifié)
- [ ] Titres explicites (ex: "Rentabilité Nette Superviseur (FCFA)")

## Gate de sortie (G2)

- [x] Dimensions en place *(Sprint 1)*
- [ ] 5 dashboards opérationnels, requêtes < 2s
- [ ] Premiers KPI visibles dans chaque dashboard

**Décision** : GO Sprint 3 / NO-GO (bloquants à documenter dans [chef_projet/RISQUES.md](../chef_projet/RISQUES.md))

---

## Rétrospective

- Qu'est-ce qui a bien marché ?
- Qu'est-ce qui a bloqué ?
- Statut : 🟢 / 🟡 / 🔴
- Ajustements pour Sprint 3 :
