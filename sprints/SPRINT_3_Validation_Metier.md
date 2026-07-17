# Sprint 3 — Dashboards finaux + validation métier (19–25 juillet 2026)

> ℹ️ **Ajusté après Sprint 1.** `fct_stocks` est un **snapshot courant** (1 ligne par lot), pas un historique quotidien — `KPI-105` (rotation de stock) ne peut pas calculer une vraie valeur de stock moyenne sur la période. S-502 devra utiliser la valeur de stock **actuelle** comme proxy (documenté comme limitation, pas silencieusement approximé) ; un historique quotidien via `dbt snapshot` reste une amélioration Sprint 2+ si jugée nécessaire. Par ailleurs, `KPI-306` (volume agent en kg) a été corrigé dans [bi/07_Dictionnaire_KPI_Technique.md](../bi/07_Dictionnaire_KPI_Technique.md) : utiliser `fct_ventes.quantite_en_kg`, jamais `quantite` brut (mélange kg/cartons selon le produit).

**Objectif** : dashboards polis, tous les KPI visibles, sign-off Direction.
**Jalon Roadmap** : G3 — *Validation Direction*
**Owner sprint** : BI Dev (exécution) / PO (gate)

---

## Backlog du sprint

Voir détail complet dans [owner/02_Backlog.md](../owner/02_Backlog.md).

| # | Story | Priorité |
|---|-------|----------|
| S-102 | KPI Rentabilité nette (marge − salaires − dépenses) | 🔴 MUST |
| S-103 | Courbe d'évolution mensuelle (jan → juin) | 🔴 MUST |
| S-202 | Produits vendus à perte (prix vente < prix achat) | 🔴 MUST |
| S-302 | Coût équipe réel par superviseur (salaires + incentives) | 🔴 MUST |
| S-402 | KPI Agents déficitaires (incentive > marge générée) | 🔴 MUST |
| S-502 | Rotation de stock par produit (CA / stock moyen) | 🔴 MUST |
| — | Affinage : filtres interactifs, couleurs, alertes visuelles 🔴🟡🟢 | 🟡 SHOULD |

---

## Plan jour par jour

| Jour | Livrable | Owner | Validation |
|------|----------|-------|------------|
| Lun 19 – Mar 20 | Requêtes optimisées (< 1s si possible), filtres interactifs, couleurs cohérentes | BI Dev | PO |
| Mer 21 | Les ~25 KPI MVP vérifiés présents dans les dashboards, drill-down ajouté | BI Dev | Architecte (perf) |
| Jeu 22 | **Réunion direction** : walkthrough, validation des chiffres, feedback capturé | PO + Chef Projet | Directeur + Mahamane |
| Ven 23 | `dbt docs generate`, README dbt, glossaire, template Excel exportable | Architecte | Chef Projet |

---

## Definition of Done du sprint

Sous-ensemble de [chef_projet/09_Qualite_DoD.md](../chef_projet/09_Qualite_DoD.md) applicable — *pour un KPI* et *pour une Session de Validation Métier* :

- [ ] Chaque KPI : définition écrite, formule SQL testée, cible/seuil documenté, entré dans le Dictionnaire KPI ([bi/07_Dictionnaire_KPI_Technique.md](../bi/07_Dictionnaire_KPI_Technique.md) + [bi/07_Dictionnaire_KPI_Metier.md](../bi/07_Dictionnaire_KPI_Metier.md))
- [ ] Session de validation : invitation Direction + 2 superviseurs min, checklist "chiffres cohérents ?" / "anomalies ?" passée
- [ ] Notes prises + tickets créés pour tout changement demandé
- [ ] Signature d'approbation obtenue

## Gate de sortie (G3)

- [ ] 5 dashboards finalisés
- [ ] ~25 KPI MVP opérationnels
- [ ] Sign-off Direction obtenu
- [ ] Anomalies découvertes documentées (produits déficitaires, superviseurs à restructurer)

**Décision** : GO Sprint 4 / NO-GO (bloquants à documenter dans [chef_projet/RISQUES.md](../chef_projet/RISQUES.md))

---

## Rétrospective

- Qu'est-ce qui a bien marché ?
- Qu'est-ce qui a bloqué ?
- Statut : READY FOR GO-LIVE ? 🟢 / 🟡 / 🔴
- Ajustements pour Sprint 4 :
