# Architecture Decision Records (ADR) – DAMS BI

---

## ADR-001 : PostgreSQL comme Data Warehouse

**Date** : Juillet 2026  
**Status** : ✅ ACCEPTÉE  
**Décideur** : Mahamane (Architect)

### Problème
On a besoin d'une base analytique pour les 5 dashboards. Choix : PostgreSQL vs BigQuery vs Snowflake.

### Options Évaluées

| Aspect | PostgreSQL | BigQuery | Snowflake |
|--------|------------|----------|-----------|
| **Coût démarrage** | Gratuit | Paiement requête | Gratuit trial → payant |
| **Maintenance** | Auto (LWS cPanel) | Serverless | Serverless |
| **Temps setup** | 1 jour | 2 heures | 4 heures |
| **Performance (100M lignes)** | Bonne | Excellente | Excellente |
| **Scalabilité** | Limite ~500M | Illimitée | Illimitée |
| **Skillset existant** | ✅ Mahamane | ❌ Non | ❌ Non |

### Décision
**PostgreSQL** (même instance que DAMS production, schéma `bi_` séparé)

### Justification
1. **Coût** : Zéro (déjà payée chez LWS)
2. **Maintenance** : Aucune (cPanel géré)
3. **Scalabilité suffisante** : 6 mois de données = ~50M lignes max
4. **Mahamane maîtrise** PostgreSQL
5. **Peut passer à Snowflake en V2** si besoin (migration triviale)

### Conséquences
- ✅ Aucun coût additionnel
- ❌ Performances limites si beaucoup de requêtes simultanées (mitigé par cache)
- ❌ Pas de historique temps réel (refresh nuit)

---

## ADR-002 : dbt pour l'ETL

**Date** : Juillet 2026  
**Status** : ✅ ACCEPTÉE  
**Décideur** : Mahamane (Data Architect)

### Problème
On doit transformer les données DAMS transactionnelles en schéma analytique. Choix : dbt vs Airflow vs Python pur.

### Options Évaluées

| Aspect | dbt | Airflow | Python pur |
|--------|-----|---------|-----------|
| **Setup** | 1 jour | 3 jours | 2 heures |
| **Maintenance SQL** | 💪 Native | Faible | ❌ Mélangé |
| **Orchestration** | ✅ Intégrée | ✅✅ Robuste | ❌ Manuel |
| **Documentation** | 🌟 Excellente | Bonne | Faible |
| **Coût** | Gratuit | Gratuit (OSS) | Gratuit |
| **Test data quality** | ✅ Built-in | Plugin | À coder |
| **Learning curve** | Rapide | Raide | Moyen |

### Décision
**dbt** (dbt Cloud gratuit, ou dbt Core self-hosted)

### Justification
1. **SQL-first** : ta force est SQL, pas Python orchestre
2. **Documentation auto** : génère lineage + tests automatiquement
3. **Data quality intégrée** : tests de nullité, unicité, etc.
4. **Scalabilité future** : passe facilement de dbt Core → dbt Cloud
5. **Comunauté large** : exemples + support faciles

### Conséquences
- ✅ Transformations claires et testables
- ✅ Lineage généré automatiquement
- ❌ Nécessite apprentissage dbt (rapide)
- ❌ Externalisation de logique complexe (Python UDF si besoin)

---

## ADR-003 : Superset ou Metabase pour BI

**Date** : Juillet 2026  
**Status** : ⏳ FLEXIBLE (évaluer les deux)  
**Décideur** : Mahamane (Product Owner)

### Problème
Afficher les 5 dashboards. Choix : Superset vs Metabase vs Power BI.

### Options Évaluées

| Aspect | Superset | Metabase | Power BI |
|--------|----------|----------|----------|
| **Coût** | Gratuit OSS | Gratuit OSS | Payant (~$10/user) |
| **Setup** | Docker (1h) | Docker (30min) | SaaS |
| **UI/UX** | Moderne | Intuitive | Professionnelle |
| **Customization** | 🔥 Avancée | Limitée | Bonne |
| **SQL direct** | ✅ Oui | Oui (limité) | Oui |
| **Alertes** | ✅ Oui | Oui | Oui |
| **Intégration LDAP** | ✅ Oui | Oui | Oui |

### Décision
**Metabase** en MVP (plus rapide), possibilité de passer à **Superset** si besoin d'advanced features.

### Justification
1. **Déploiement rapide** : Metabase se lance en 30 min
2. **Suffisant pour MVP** : 5 dashboards statiques OK
3. **Pas de code** : SQL uniquement
4. **Passage à Superset facile** : même source de données PostgreSQL

### Alternative (V2)
Si besoin de customization poussée (embedding, filtres complexes) → **Superset**.

### Conséquences
- ✅ On livre les dashboards vite
- ✅ Zéro coût
- ❌ Features avancées limitées (OK pour MVP)

---

## ADR-004 : Scope Période Figée (01/01 – 30/06)

**Date** : Juillet 2026  
**Status** : ✅ ACCEPTÉE  
**Décideur** : Mahamane (Product Owner)

### Problème
Faire une analyse "ponctuelle" ou "évolutive" ? Période figée ou glissante ?

### Options

**A) Période figée (01/01 – 30/06)**
- Une seule analyse de 6 mois
- Pas de rafraîchissement
- Statique mais clair

**B) Analyse mensuelle récurrente**
- Chaque mois → nouveau rapport
- Évolutif dans le temps
- Nécessite plus d'infra

### Décision
**Période figée 01/01 – 30/06** (MVP)

### Justification
1. **Scope clair** : "Avons-nous gagné au S1 2026 ?"
2. **Pas d'infra temps réel** : extract une fois, analyser
3. **Reproductibilité** : mêmes nombres toujours
4. **Simple à déployer** : pas de refresh quotidien
5. **V2** : passer à mensuel/continu

### Conséquences
- ✅ Déploiement simplifié
- ✅ Données figées = reproductibles
- ❌ Pas de suivi temps réel
- ℹ️ **Transition V2** : ajouter refresh nuit dès septembre

---

## ADR-005 : Schéma `bi_` Isolé dans PostgreSQL

**Date** : Juillet 2026  
**Status** : ✅ ACCEPTÉE  
**Décideur** : Mahamane (Data Architect)

### Problème
Où créer les tables analytiques ? Dans `public` (DAMS) ou schéma isolé ?

### Décision
**Schéma PostgreSQL séparé : `bi_`**

```sql
CREATE SCHEMA bi_;

-- Tables de fait
CREATE TABLE bi_.fct_ventes (...)
CREATE TABLE bi_.fct_salaires (...)
CREATE TABLE bi_.fct_depenses (...)

-- Dimensions
CREATE TABLE bi_.dim_agent (...)
CREATE TABLE bi_.dim_superviseur (...)
...

-- VUEs matérialisées pour dashboards
CREATE MATERIALIZED VIEW bi_.vw_rentabilite_produit AS ...
```

### Justification
1. **Isolement** : DAMS production intact
2. **Clarté** : `bi_` = données analytiques
3. **Permissions faciles** : grant `SELECT` sur `bi_.*` uniquement
4. **Migration facile** : exporter schéma `bi_` complet

### Conséquences
- ✅ Séparation claire
- ✅ Zéro impact production
- ❌ Duplication données (OK pour MVP)

---

## ADR-006 : Refresh ETL = Nuit (Batch, pas Temps Réel)

**Date** : Juillet 2026  
**Status** : ✅ ACCEPTÉE  
**Décideur** : Mahamane (Data Architect)

### Problème
Quand rafraîchir les données ? Temps réel vs batch nuit ?

### Décision
**Batch nuit** (23h00 Mali time)

```bash
# Chaque nuit, dbt refresh
dbt run --profiles-dir ~/.dbt --select bi_
# Approx 15-30 min
```

### Justification
1. **Suffisant** : dashboards lus le matin
2. **Pas de coût** : une seule exécution/jour
3. **Pas de complexité** : pas de streaming, pas de dépendances
4. **Reproductibilité** : même fenêtre tous les jours

### Conséquences
- ✅ Simple
- ✅ Zéro coût infra
- ❌ Données "d'hier" (OK pour BI stratégique)

---

## Résumé Stack

```
DAMS (Django, PostgreSQL)
        ↓
    dbt run (nightly 23h)
        ↓
PostgreSQL schéma `bi_`
(facts + dimensions)
        ↓
Metabase (dashboards)
        ↓
PDF exports Excel (rapports)
```

**Infrastructure** :
- PostgreSQL (LWS cPanel) – 0€
- dbt Core (local ou VM) – 0€
- Metabase Docker – 0€
- **Total : 0€ (MVP)**

**Timing**:
- Semaine 1-2 : dbt modeling + tests
- Semaine 3 : dashboards Metabase
- Semaine 4 : validation + exports
- **Go-live** : Fin juillet 2026
