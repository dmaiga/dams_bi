# Risques – DAMS BI MVP

**Propriétaire** : Chef de Projet  
**Cadence** : Review hebdo (Ven 16:00)  
**Seuil escalade** : P1 (bloquant) → immédiat

---

## Matrice Risques

| # | Risque | Impact | Probabilité | Score | Mitigation | Owner | Status |
|---|--------|--------|------------|-------|-----------|-------|--------|
| **R1** | Données DAMS incohérentes | 🔴 Haut | 🟡 Moyen | **MOYEN** | Audit DAMS S1J1, sample 10k lignes | Architecte | 🟢 OK |
| **R2** | PostgreSQL plein | 🔴 Haut | 🟢 Faible | **FAIBLE** | Cleanup avant S4, backup quotidien | Architecte | 🟢 OK |
| **R3** | Mahamane indisponible | 🔴 Haut | 🟡 Moyen | **MOYEN** | Doc complète, support escalade PO | Chef Proj | 🟡 WATCH |
| **R4** | Requêtes Metabase trop lentes | 🟡 Moyen | 🟡 Moyen | **MOYEN** | Optimiser index S2, materialized views | BI Dev | 🟡 WATCH |
| **R5** | Direction rejette KPI objectif 50kg | 🟡 Moyen | 🟢 Faible | **FAIBLE** | Valider S2, ajuster si besoin | PO | 🟢 OK |
| **R6** | ROT/superviseur confond dual login | 🟡 Moyen | 🟡 Moyen | **MOYEN** | Training clair S4, glossaire distribué | Architecte | 🟡 WATCH |
| **R7** | Dépenses: données manquent catégorisées | 🟡 Moyen | 🟡 Moyen | **MOYEN** | Audit Depense table S1, valider champs | BI Dev | 🟡 WATCH |
| **R8** | Agents objectif: données jour incomplètes | 🟡 Moyen | 🟢 Faible | **FAIBLE** | Sample agents S1, handle NULLs | BI Dev | 🟢 OK |

---

## 🔴 Risques P1 (Bloquants)

**Aucun actuellement**

---

## 🟡 Risques P2 (À Monitorer)

### **R3 : Mahamane Indisponible**
- **Impact** : Tout arrête (Mahamane = 1 personne)
- **Proba** : Moyen (maladie, urgence)
- **Mitigation** :
  - [ ] Docs SUPER claires (checklist + README complets)
  - [ ] Code dbt = propre et commenté
  - [ ] Setup GitHub + Wiki documenter
  - [ ] Escalade : PO peut supporter S2+
- **Trigger** : Si absent > 1 jour en semaine clé (S1/S4)

---

### **R4 : Requêtes Metabase Lentes (> 2s)**
- **Impact** : Dashboards inutilisables
- **Proba** : Moyen (données volumineuses, requêtes inefficaces)
- **Mitigation** :
  - [ ] Tester index PostgreSQL (agent_id, superviseur_id, date)
  - [ ] Materialized views si besoin (pour agrégations lourdes)
  - [ ] Caching Metabase (15 min)
  - [ ] Fallback : données pré-calculées
- **Trigger** : Si > 10% requêtes > 2s

---

### **R6 : ROT/Superviseur Confond Dual Login**
- **Impact** : Utilisateur perd confiance, confusion
- **Proba** : Moyen (changement de paradigme)
- **Mitigation** :
  - [ ] Documentation CRISTAL CLAIRE dans GLOSSAIRE.md
  - [ ] Training S4 (15 min, visuel)
  - [ ] Support direct Mahamane (slack réactif)
- **Trigger** : Si utilisateur confus au training S4

---

### **R7 : Dépenses Non Catégorisées**
- **Impact** : Dashboard dépenses = incomplet
- **Proba** : Moyen (données existantes = peut être sales)
- **Mitigation** :
  - [ ] Audit table Depense S1J1 (vérifier champ categorie)
  - [ ] Vérifier 100% rows ont categorie
  - [ ] Fallback : créer "Divers" pour non-classées
  - [ ] Plan correction : ROT doit catégoriser S2
- **Trigger** : Si > 5% Depense sans categorie

---

## 🟢 Risques P3 (Faible – Infra)

- **R1** : DAMS incohérente → Audit S1J1 déjà planné ✅
- **R2** : PostgreSQL plein → Cleanup routine + backup ✅
- **R5** : Direction rejette KPI 50kg → Validé en S2, flexible ✅
- **R8** : Données jours incomplètes → Sample agents S1 ✅

---

## 📋 Action Items

### **À faire S1 (Avant Ven 11 Juil)**
- [ ] **Audit DAMS** : 10k lignes Vente, nullité, cohérence (R1)
- [ ] **Vérifier table Depense** : 100% rows catégorisées ? (R7)
- [ ] **Sample agents** : Données jours complètes ? (R8)
- [ ] **Index PostgreSQL** : agent_id, superviseur_id, date (R4)

### **À faire S2 (Avant Ven 18 Juil)**
- [ ] **Valider KPI 50kg** avec Direction (R5)
- [ ] **Training ROT/dual login** prep (doc + visuel) (R6)
- [ ] **Tester requêtes Metabase** : % < 2s ? (R4)
- [ ] **Escalade Mahamane** si indisponibilité (R3)

### **À faire S3 (Avant Ven 25 Juil)**
- [ ] **Vérifier support ROT** pendant training (R6)
- [ ] **Finaliser mitigation dépenses** si besoin (R7)

### **À faire S4 (Avant Ven 30 Juil)**
- [ ] **Training users** : ROT, superviseur, direction (R6)
- [ ] **QA finale** : requêtes < 2s ? (R4)
- [ ] **Backup + recovery test** (R2)

---

## 🔄 Escalade Process

**Si risque se concrétise** :

1. **IMMÉDIAT** : Slack channel #dams-bi-risks (ou direct Mahamane)
2. **15 min** : Chef Projet identifie sévérité (P1 vs P2 vs P3)
3. **30 min** : Réunion triage (Mahamane + PO + Chef Proj)
4. **PLAN** : Décider : Accept / Mitigate / Escalade / Pivot
5. **TRACK** : Update ligne risque + plan d'action

---

## ✅ Validation

**Risques revisités** : Ven 11 Juil, Ven 18 Juil, Ven 25 Juil, Ven 30 Juil

**Propriétaire** : Chef de Projet  
**Status** : 🟢 MONITORED (pas de P1 actuellement)

---

**Signature** : Chef Projet  
**Date** : 2 Juillet 2026  
**Prochaine review** : Ven 11 Juil 16:00

