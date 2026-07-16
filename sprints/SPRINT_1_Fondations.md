# Sprint 1 — Fondations (05–11 juillet 2026)

> ⏸️ **Statut : reporté.** Avant de coder, le schéma cible a été confronté au schéma réel de production (`input/dams_2026-07-12.dump`) — écarts significatifs trouvés et corrigés dans [architecte/05_Architecture.md](../architecte/05_Architecture.md#note-de-traçabilité) et [architecte/FLUX_PAIEMENT.md](../architecte/FLUX_PAIEMENT.md) (voir aussi R9/R10/R11 dans [chef_projet/RISQUES.md](../chef_projet/RISQUES.md)). Le plan jour par jour ci-dessous reste la cible mais devra être ajusté au redémarrage (le nombre réel de modèles staging nécessaires est plus élevé que prévu).

**Objectif** : projet dbt opérationnel + 5 fact tables chargées et testées dans le schéma `bi_`.
**Jalon Roadmap** : G1 — *Facts OK*
**Owner sprint** : Architecte (exécution) / Chef Projet (gate)

---

## Backlog du sprint

Voir détail complet dans [owner/02_Backlog.md](../owner/02_Backlog.md).

| # | Story | Priorité |
|---|-------|----------|
| S-001 | Projet dbt + schéma `bi_` isolé | 🔴 MUST |
| S-002 | 5 fact tables (ventes, salaires, dépenses, stocks, agrégats) | 🔴 MUST |
| S-003 | 5+ dimensions *(amorcé, finalisé Sprint 2)* | 🔴 MUST |
| S-004 | 15+ tests dbt (nullité, unicité, logique métier) | 🔴 MUST |

---

## Plan jour par jour

| Jour | Livrable | Owner | Validation |
|------|----------|-------|------------|
| Lun 5 | Structure dossiers, `dbt init`, schéma `bi_` créé, `.env.example` + `packages.yml` + `require-dbt-version` figée (ADR-007) | Architecte | Mahamane |
| Mar 6 | 4 staging models (`stg_ventes`, `stg_salaires`, `stg_depenses`, `stg_stocks`) | BI Dev | Architecte |
| Mer 7 | `fct_ventes` testée (~50k lignes attendu) | BI Dev | Architecte + Chef Projet |
| Jeu 8 | `fct_salaires` + `fct_depenses` testées | BI Dev | Architecte |
| Ven 9 | `fct_stocks` + 15 tests dbt (`dbt test` vert) | BI Dev | Chef Projet |

---

## Definition of Done du sprint

Sous-ensemble de [chef_projet/09_Qualite_DoD.md](../chef_projet/09_Qualite_DoD.md) applicable — *pour un dbt Model (Fact ou Dimension)* :

- [ ] Code SQL écrit et testé
- [ ] Schéma défini avec types corrects
- [ ] Au moins 2 tests dbt par fact : nullité + unicité (PK)
- [ ] Commentaires documentés sur chaque colonne
- [ ] Pas de valeurs hardcodées (variables/macros)
- [ ] Aucun secret/credential/host en dur — config via env ([architecte/04_ADR.md — ADR-007](../architecte/04_ADR.md))
- [ ] Nombre de lignes ≈ attendu (comparé à DAMS prod)
- [ ] `dbt parse` réussit sans erreur
- [ ] Git push avec message clair (`feat(...)`)

## Gate de sortie (G1)

- [ ] 5 fact tables chargées
- [ ] 15+ tests dbt passent (`dbt test`)
- [ ] Données cohérentes avec DAMS production (comptages vérifiés)

**Décision** : GO Sprint 2 / NO-GO (bloquants à documenter dans [chef_projet/RISQUES.md](../chef_projet/RISQUES.md))

---

## Rétrospective

- Qu'est-ce qui a bien marché ?
- Qu'est-ce qui a bloqué ?
- Statut : 🟢 / 🟡 / 🔴
- Ajustements pour Sprint 2 :
