# Planning – DAMS BI MVP

**Durée** : 4 semaines (Juillet 2026)  
**Objectif** : Livrer 5 dashboards Metabase + infrastructure BI  
**Owner** : Chef de Projet

---

## Vue d'Ensemble

```
Semaine 1 (05–11 Juil)  │ Fondations (dbt + Facts)
Semaine 2 (12–18 Juil)  │ Modèles (Dimensions + Dashboards v1)
Semaine 3 (19–25 Juil)  │ Dashboards (Version finale)
Semaine 4 (26–31 Juil)  │ Validation + Go-Live
```

---

## Semaine 1 : Fondations (05–11 Juillet)

### Objectif
Avoir dbt project fonctionnel + 5 fact tables prêts

### Jour 1 (Lun 5 Juil) : Setup & Planning
- [ ] Créer structure dossiers (owner/, architecte/, bi/, chef_projet/, shared/)
- [ ] Initialiser dbt project (`dbt init`)
- [ ] Setup PostgreSQL : créer schéma `bi_`
- [ ] Planning réunion avec équipe (30 min) : valider calendrier
- [ ] **Livrables** : dbt project opérationnel + schéma prêt

**Owner** : Architecte  
**Validation** : Mahamane

---

### Jour 2 (Mar 6 Juil) : Staging Models
- [ ] Créer modèles staging (stg_ventes, stg_salaires, stg_depenses, stg_stocks)
- [ ] SQL brut (SELECT * FROM source) sans transformation
- [ ] Tester extraction (nombre de lignes cohérents ?)
- [ ] **Livrables** : 4 staging models

**Owner** : BI Dev  
**Validation** : Architecte

---

### Jour 3 (Mer 7 Juil) : Fact Tables
- [ ] Créer `fct_ventes` (fact principal)
  - agent_id, superviseur_id, produit_id, fournisseur_id, quantité, prix_achat, prix_vente, date
  - marge_unitaire = prix_vente − prix_achat
  - ~50k lignes estimé
- [ ] Tester nombre lignes vs DAMS production
- [ ] **Livrables** : fct_ventes testée

**Owner** : BI Dev  
**Validation** : Architecte + Chef Projet (DoD ?)

---

### Jour 4 (Jeu 8 Juil) : Fact Salaires + Dépenses
- [ ] Créer `fct_salaires`
  - agent_id, superviseur_id, date (mois), salaire_base, incentive, salaire_total
- [ ] Créer `fct_depenses`
  - rot_id, date, categorie, montant
- [ ] Tests : tous salaires présents ? dépenses cohérentes ?
- [ ] **Livrables** : 2 fact tables testées

**Owner** : BI Dev  
**Validation** : Architecte

---

### Jour 5 (Ven 9 Juil) : Fact Stocks + Tests
- [ ] Créer `fct_stocks`
  - produit_id, fournisseur_id, date, quantite_restante, valeur_stock, jours_en_stock
- [ ] Écrire 15+ tests dbt (nullité, unicité, logique métier)
- [ ] `dbt test` : tous passent ?
- [ ] **Livrables** : 5 facts + 15 tests

**Owner** : BI Dev  
**Validation** : Chef Projet (DoD check : tests = OK ?)

---

### Rétrospective S1 (Ven 16:00)
- [ ] Tous les facts créés ? ✅
- [ ] Tous les tests passent ? ✅
- [ ] Données cohérentes avec DAMS ? ✅
- [ ] **Status** : VERT ou JAUNE ou ROUGE
- [ ] **Blockers** : Documenté pour S2

---

## Semaine 2 : Modèles + Dashboards V1 (12–18 Juillet)

### Objectif
Avoir dimensions créées + 5 dashboards Metabase version 1

### Jour 1 (Lun 12 Juil) : Dimensions
- [ ] Créer `dim_agent` (agent_id, nom, type_agent, superviseur_id, est_actif)
- [ ] Créer `dim_superviseur` (superviseur_id, nom, est_actif)
- [ ] Créer `dim_produit` (produit_id, nom, categorie, fournisseur_id)
- [ ] Créer `dim_fournisseur` (fournisseur_id, nom, est_actif)
- [ ] Créer `dim_temps` (date_id, date, jour, mois, annee)
- [ ] **Livrables** : 5 dimensions chargées

**Owner** : Architecte (Data Modeling)  
**Validation** : BI Dev

---

### Jour 2–3 (Mar 13 + Mer 14 Juil) : Metabase Setup
- [ ] Déployer Metabase Docker (ou serveur)
- [ ] Connecter à PostgreSQL schéma `bi_`
- [ ] Tester requêtes basiques (`SELECT COUNT(*) FROM fct_ventes`)
- [ ] Créer 5 dashboards vides (noms définis)
- [ ] **Livrables** : Metabase opérationnel + 5 dashboards shells

**Owner** : BI Dev  
**Validation** : Architecte

---

### Jour 4–5 (Jeu 15 + Ven 16 Juil) : Dashboards V1
- [ ] Dashboard 1 (Santé Globale) : 5 cartes + 3 courbes
- [ ] Dashboard 2 (Rentabilité Produit) : 1 table + 2 graphiques
- [ ] Dashboard 3 (Performance Superviseur) : 1 table + dépenses
- [ ] Dashboard 4 (Performance Agent) : 1 table + alertes objectif
- [ ] Dashboard 5 (Stock & Fournisseur) : 1 table + 2 graphiques
- [ ] **Livrables** : 5 dashboards v1 (requêtes < 2s)

**Owner** : BI Dev  
**Validation** : PO + Architecte

---

### Rétrospective S2 (Ven 16:00)
- [ ] 5 dimensions en place ? ✅
- [ ] 5 dashboards créés ? ✅
- [ ] Requêtes rapides (< 2s) ? ✅
- [ ] Premiers KPI visibles ? ✅
- [ ] **Status** : VERT / JAUNE / ROUGE
- [ ] **Ajustements** pour S3

---

## Semaine 3 : Dashboards Finaux (19–25 Juillet)

### Objectif
Polir dashboards + tous les KPI visibles + validation métier

### Jour 1–2 (Lun 19 + Mar 20 Juil) : Affinage Dashboards
- [ ] Optimiser requêtes (< 1s si possible)
- [ ] Ajouter filtres interactifs (superviseur, produit, mois)
- [ ] Couleurs cohérentes (palette DAMS)
- [ ] Descriptions claires (tooltip / help text)
- [ ] Alertes/warnings visibles (🔴 rouge, 🟡 jaune, 🟢 vert)
- [ ] **Livrables** : Dashboards polies

**Owner** : BI Dev  
**Validation** : PO

---

### Jour 3 (Mer 21 Juil) : KPI Complets
- [ ] Vérifier 28 KPI présents dans dashboards
- [ ] Ajouter drill-down (click → détail)
- [ ] Créer vues matérialisées si besoin (agrégations)
- [ ] **Livrables** : Tous KPI opérationnels

**Owner** : BI Dev  
**Validation** : Architecte (performance ?)

---

### Jour 4 (Jeu 22 Juil) : Validation Métier
- [ ] **Réunion direction** (1h)
  - Walkthrough 5 dashboards
  - Valider chiffres (CA, marge, rentabilité cohérents ?)
  - Questions / feedbacks capturés
- [ ] Corriger bugs mineurs (typos, couleurs, etc.)
- [ ] **Livrables** : Sign-off direction 🚀

**Owner** : PO + Chef Projet  
**Participation** : Directeur + Mahamane

---

### Jour 5 (Ven 23 Juil) : Dbt Docs + Export
- [ ] `dbt docs generate` (lineage complet)
- [ ] Exporter README dbt + glossaire
- [ ] Créer rapports Excel exportables (template)
- [ ] **Livrables** : Documentation complete

**Owner** : Architecte  
**Validation** : Chef Projet

---

### Rétrospective S3 (Ven 16:00)
- [ ] 5 dashboards finalisés ? ✅
- [ ] 28 KPI opérationnels ? ✅
- [ ] Validation direction OK ? ✅
- [ ] Anomalies découvertes ? Documentées ?
- [ ] **Status** : READY FOR GO-LIVE ?

---

## Semaine 4 : Validation & Go-Live (26–31 Juillet)

### Objectif
Tests finaux + déploiement production + support initial

### Jour 1 (Lun 26 Juil) : Tests Finaux
- [ ] Tout `dbt test` passe ? ✅
- [ ] Toutes requêtes < 2s ? ✅
- [ ] Aucune donnée NULL anormale ? ✅
- [ ] Dashboards rendent sans erreur 500 ? ✅
- [ ] Backups PostgreSQL OK ? ✅
- [ ] **Livrables** : Checklist QA signée

**Owner** : Chef Projet  
**Validation** : Direction

---

### Jour 2 (Mar 27 Juil) : Documentation Finale
- [ ] README complet dans chaque dossier
- [ ] User guide "Comment lire les dashboards" (1 page)
- [ ] FAQ troubleshooting
- [ ] Contacts support (Mahamane email/slack)
- [ ] **Livrables** : Docs imprimables

**Owner** : Architecte + BI Dev  
**Validation** : Chef Projet

---

### Jour 3 (Mer 28 Juil) : Déploiement Production
- [ ] Vérifier schéma `bi_` en prod (permissions OK ?)
- [ ] Tester cron dbt (run nuit 23h00)
- [ ] Créer alertes email si dbt fail
- [ ] Setup Metabase (URL, domaine, SSL si besoin)
- [ ] Distribuer credentials (Direction + superviseurs)
- [ ] **Livrables** : Infrastructure en production

**Owner** : Architecte + BI Dev  
**Validation** : Chef Projet

---

### Jour 4–5 (Jeu 29 + Ven 30 Juil) : Training + Support
- [ ] **Training direction** (30 min)
  - Walkthrough dashboards
  - Où chercher les réponses
  - Qui contacter si problème
  - Questions ?
- [ ] **Training superviseurs** (optionnel, 20 min)
  - Dashboard 4 (performance agents)
  - Comment voir qui est sous objectif 50kg/jour
- [ ] Supporter questions (chat/email en direct)
- [ ] **Livrables** : Direction autonome sur dashboards

**Owner** : PO + Mahamane  
**Audience** : Direction + superviseurs (opt)

---

### **✅ GO-LIVE OFFICIEL (Ven 30 Juil)**

```
              ✅ DAMS BI v1.0 EN PRODUCTION
  
  5 Dashboards Metabase
  28 KPI Actifs
  Infrastructure BI Opérationnelle
  Direction Formée
  Support 24/5 (Mahamane)
```

---

### Jour 5 (Ven 30 Juil 16:00) : Rétrospective Finale
- [ ] Qu'est-ce qui a bien marché ?
- [ ] Qu'est-ce qui s'est mal passé ?
- [ ] Quoi améliorer en V1.5 (août) ?
- [ ] Quoi pour V2 (septembre+) ?
- [ ] Merci + celebración 🎉

**Owner** : Chef Projet  
**Participants** : Toute l'équipe

---

## 🚨 Points de Contrôle (Gate Critiques)

| Week | Gate | Critère | Owner |
|------|------|---------|-------|
| **S1** | Facts OK | 5 facts chargées + 15 tests passent | Chef Proj |
| **S2** | Dashboards v1 | 5 dashboards opéractionnels < 2s | Chef Proj |
| **S3** | Validation | Sign-off direction | PO |
| **S4** | Go-Live | QA checklist + production déploié | Chef Proj |

---

## 🎯 KPI Projet

| Métrique | Cible |
|----------|-------|
| Temps exécution requête | < 2 sec |
| % tests dbt passés | 100% |
| Availability dashboards | 99% (24/5) |
| Time-to-answer question métier | < 1 min |
| User satisfaction | > 4/5 (survey) |

---

## 📞 Escalades & Risques

**Si blocage identifié** :
1. Notifier Chef Projet immédiatement (slack)
2. Créer ticket dans `chef_projet/risques.md`
3. Réunion triage (30 min) si bloquant
4. Plan d'action documenté

**Rythme de suivi** :
- **Daily standup** : 15 min (9:30 AM) si nécessaire
- **Weekly review** : Ven 16:00 (rétrospective)
- **Blockers** : Slack immédiat

---

## ✨ Après Go-Live

### Août 2026 (V1.5 - Améliorations)
- Refresh hourly (vs nuit)
- Alertes automatiques (prix anormal, déficitaires)
- Export PDF dashboards (monthly reports)
- Nouvelles questions métier (backlog PO)

### Septembre+ (V2 - Fonctionnalités)
- Assistant BI conversationnel (RAG)
- Prévisions ventes (ML)
- Analyses superviseur (drill-down plus fin)
- Recommandations (IA)

---

**Validé par** : Chef Projet  
**Dernière maj** : 2 Juillet 2026  
**Status** : ✅ READY

