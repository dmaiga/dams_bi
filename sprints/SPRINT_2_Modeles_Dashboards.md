# Sprint 2 — Dimensions + Dashboards v1 (12–18 juillet 2026)

**Objectif** : dimensions créées + Metabase connecté + 5 dashboards v1 (requêtes < 2s).
**Jalon Roadmap** : G2 — *Dashboards v1 opérationnels*
**Owner sprint** : BI Dev (exécution) / Chef Projet (gate)

---

## Backlog du sprint

Voir détail complet dans [owner/02_Backlog.md](../owner/02_Backlog.md).

| # | Story | Priorité |
|---|-------|----------|
| S-003 | Finalisation des 5 dimensions (agent, superviseur, produit, fournisseur, temps) | 🔴 MUST |
| S-101 | CA, coût d'achat, marge brute du semestre (Dashboard 1) | 🔴 MUST |
| S-201 | Classement produits par marge (Dashboard 2) | 🔴 MUST |
| S-301 | CA et marge par superviseur (Dashboard 3) | 🔴 MUST |
| S-401 | Agents atteignant l'objectif 50kg/jour (Dashboard 4) | 🔴 MUST |
| S-501 | Valeur totale du stock immobilisé (Dashboard 5) | 🔴 MUST |

---

## Plan jour par jour

| Jour | Livrable | Owner | Validation |
|------|----------|-------|------------|
| Lun 12 | 5 dimensions chargées (`dim_agent`, `dim_superviseur`, `dim_produit`, `dim_fournisseur`, `dim_temps`) | Architecte | BI Dev |
| Mar 13 – Mer 14 | Metabase déployé, connecté au schéma `bi_`, 5 dashboards shells créés | BI Dev | Architecte |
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

- [ ] 5 dimensions en place
- [ ] 5 dashboards opérationnels, requêtes < 2s
- [ ] Premiers KPI visibles dans chaque dashboard

**Décision** : GO Sprint 3 / NO-GO (bloquants à documenter dans [chef_projet/RISQUES.md](../chef_projet/RISQUES.md))

---

## Rétrospective

- Qu'est-ce qui a bien marché ?
- Qu'est-ce qui a bloqué ?
- Statut : 🟢 / 🟡 / 🔴
- Ajustements pour Sprint 3 :
