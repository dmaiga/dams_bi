# Glossaire DAMS BI

Définitions métier essentielles (pour éviter les confusions)

---

## 🏪 Acteurs & Rôles

### **Agent Terrain (Mamy)**
- **Définition** : Vendeur terrain qui vend directement aux clients (petit volume)
- **Objectif fixe** : 50 kg/jour minimum
- **Rémunération** : Salaire de base + Incentive (25 FCFA/kg)
- **Superviseur** : Qui l'encadre (superviseur terrain)

### **Agent Gros**
- **Définition** : Vendeur qui vend en gros (volume élevé)
- **Rémunération** : Pas de salaire fixe, commission selon volume (paliers)
- **Objectif** : Pas de KPI 50kg/jour (il vend en poids + cartons)

### **Superviseur (Entrepôt)**
- **Définition** : Manager terrain qui encadre les agents, collecte l'argent
- **Rôles** :
  - Recouvrir ses agents (collecter l'argent qu'ils ont vendu)
  - Distribuer stock aux agents
  - Motiver agents à dépasser 50 kg/jour
  - Remise son argent au ROT
- **Rémunération** : Salaire de base + Dotation de fonction + Bonus (kg supervisés)

### **ROT (Responsable Opérations Trésorier)**
- **Définition** : **PAS une entité**, c'est un **rôle** porté par UN superviseur
- **Système** : Même personne = 2 comptes (dual login)
  - Compte 1 : type `superviseur` (recouvrir agents)
  - Compte 2 : type `rot` (effectuer dépenses, verser banque)
- **Rôles** :
  - Recevoir remises de tous les superviseurs
  - Effectuer dépenses opérationnelles (transport, carburant, etc.)
  - Verser à la banque
  - Se "couvrir lui-même" (recouvrer son compte superviseur)
- **Rémunération** : Idem superviseur

### **Direction**
- **Définition** : Décideurs stratégiques, lecteurs des dashboards
- **Questions** : Faisons-nous des bénéfices ? Quels produits arrêter ?

### **Trésorier (=ROT)**
- **Alias** : Même chose que ROT (rôle de superviseur)

---

## 💰 Concepts Financiers

### **CA (Chiffre d'Affaires)**
- **Définition** : Somme de toutes les ventes (quantité × prix_vente)
- **Exemple** : 100 kg × 5,000 FCFA/kg = 500,000 FCFA de CA
- **Formule** : `SUM(quantité × prix_vente_unitaire)`

### **Prix d'Achat**
- **Définition** : Ce qu'on paie au fournisseur par unité
- **Exemple** : Riz = 2,500 FCFA/kg (prix fournisseur)
- **Tracé dans** : Lot d'entrepôt (table LotEntrepot)

### **Prix de Vente**
- **Définition** : Ce qu'on demande au client pour vendre
- **Rôle** : Décidé par ROT (trésorier), communiqué au superviseur, qui le donne à l'agent
- **Exemple** : Riz = 5,000 FCFA/kg (prix terrain)
- **Variante** : Agent peut négocier mais superviseur doit approuver

### **Marge Brute**
- **Définition** : CA − Coût d'achat = l'argent qu'on garde avant payer aucun coût
- **Exemple** : 500,000 (CA) − 250,000 (coût achat) = 250,000 marge brute
- **Formule** : `SUM((prix_vente − prix_achat) × quantité)`

### **Marge %**
- **Définition** : Marge brute en pourcentage du CA
- **Cible** : 45–55% (on garde entre 45% et 55% du CA)
- **Formule** : (Marge brute / CA) × 100%

### **Salaires & Incentives**
- **Salaire de base** : Fixe mensuel (même si on vend peu)
- **Incentive** : Bonus = kg vendus × 25 FCFA (agents terrain uniquement)
- **Exemple** : Base 100k + (500 kg × 25) = 100k + 12.5k = 112.5k

### **Dépenses (ROT)**
- **Définition** : Argent dépensé pour opérations (transport, carburant, maintenance, etc.)
- **Qui décide** : ROT/Trésorier
- **Catégories** :
  - Transport marchandise
  - Carburant
  - Maintenance véhicules
  - Frais opérationnels
  - Divers
- **Cible** : < 15% du CA

### **Rentabilité Nette** ⭐ LA CLEF
- **Définition** : Le vrai bénéfice après TOUT
- **Formule** : `Marge brute − Salaires − Dépenses`
- **Exemple** : 5M (marge) − 1.2M (salaires) − 0.4M (dépenses) = 3.4M ✅ Profit
- **Vigilance** :
  - ✅ > 0 = Nous gagnons
  - ❌ < 0 = Nous perdons
  - 🎯 Cible : > 500k/mois

---

## 📊 Données & Métriques

### **Quantité Vendue (kg)**
- **Définition** : Poids total vendu (kilogrammes)
- **Important** : Mesurée en kg, pas en "unités"
- **Lien** : Agents objectif = 50 kg/jour

### **Objectif Agent**
- **Définition** : Chaque agent terrain doit vendre minimum 50 kg/jour
- **Calcul** : Total kg vendus / Nombre de jours travaillés
- **Alerte** :
  - ✅ > 50 kg/jour = OK
  - ⚠️ 40–50 kg/jour = Alerte (superviseur doit motiver)
  - ❌ < 40 kg/jour = Sous-performance

### **Recouvrement**
- **Définition** : Argent qu'agent remet au superviseur
- **Flow** : Agent vend → reçoit cash → remet superviseur
- **Tracé dans** : Table Recouvrement (montant_recouvre, date, superviseur)

### **Rotation Stock**
- **Définition** : Vitesse à laquelle on tourne le stock
- **Formule** : CA produit / Stock moyen
- **Interprétation** :
  - Ratio > 2 = Rapide ✅ (bon, capital pas gelé)
  - Ratio 0.5–2 = Normal
  - Ratio < 0.5 = Lent ⚠️ (capital gelé)

### **Stock Mort**
- **Définition** : Produit qui ne se vend plus, reste longtemps
- **Vigilance** : > 60 jours en stock = à investiguer
- **Action** : Liquider ou diminuer prix

---

## 🏪 Opérations

### **Vente**
- **Définition** : Transaction agent → client
- **Tracée dans** : Table Vente (agent_id, quantité, prix_vente_unitaire, date)
- **Types** :
  - **Vente détail** : Petit volume, agents terrain
  - **Vente gros** : Grand volume, agents gros

### **Distribution (Superviseur → Agent)**
- **Définition** : Superviseur donne stock à agent pour qu'il vende
- **Tracée dans** : Table DistributionAgent
- **Immutable** : Quantité initiale ne change pas (audit)

### **Dépense (ROT)**
- **Définition** : ROT paie pour opérations (transport, carburant, etc.)
- **Tracée dans** : Table Depense
- **Catégories** : Transport, Carburant, Maintenance, Opérationnel, Divers

### **Versement Bancaire (ROT → Banque)**
- **Définition** : ROT verse à la banque l'argent restant après dépenses
- **Tracée dans** : Table VersementBancaire
- **Montants** :
  - `montant_vente` : Argent des ventes remises
  - `montant_hors_vente` : Autre source

---

## 📍 Localités & Superviseurs

### **Superviseur A, B, C, D, etc.**
- **Définition** : Chaque superviseur gère sa zone / ses agents
- **Comparaison** : BI va comparer performance superviseur A vs B
- **Métrique clé** : Rentabilité = (Marge brute équipe) − (Salaires équipe)

### **Équipe Superviseur**
- **Définition** : Ensemble agents sous un superviseur
- **Coût** : Salaires agents + salaire superviseur lui-même

---

## 🎯 KPI Essentiels

| Acronyme | Signification |
|----------|---------------|
| **CA** | Chiffre d'Affaires |
| **KPI** | Key Performance Indicator (indicateur clé) |
| **ROT** | Responsable Opérations Trésorier |
| **DW** | Data Warehouse (entrepôt de données) |
| **ETL** | Extract-Transform-Load (processus données) |
| **BI** | Business Intelligence (analytics) |
| **S1, S2, S3, S4** | Semaine 1, 2, 3, 4 |
| **MVP** | Minimum Viable Product (version mini) |

---

## 🚨 Signaux d'Alerte (À Monitorer)

### **🔴 ROUGE (Action immédiate)**
- Produit vendu à perte (marge < 0)
- Superviseur déficitaire (coût équipe > marge)
- Dépenses > 20% du CA
- Agent objectif < 40 kg/jour

### **🟡 JAUNE (Investiguer)**
- Marge % < 40%
- Salaires > 35% du CA
- Dépenses > 15% du CA
- Agent objectif 40–50 kg/jour (limite)
- Stock en > 60 jours

### **🟢 VERT (OK)**
- Marge % 45–55%
- Salaires < 35% du CA
- Dépenses < 15% du CA
- Agent objectif > 50 kg/jour
- Stock rotation > 2

---

## 💡 Exemples Concrets

### **Scenario 1 : Superviseur rentable**
```
CA généré        : 3,000,000 FCFA
Coût achat       : 1,500,000 (50%)
──────────────────────────────
Marge brute      : 1,500,000

Salaires équipe  : 500,000
──────────────────────────────
Rentabilité      : 1,000,000 ✅ BON
```

### **Scenario 2 : Superviseur déficitaire**
```
CA généré        : 1,200,000 FCFA
Coût achat       : 600,000
──────────────────────────────
Marge brute      : 600,000

Salaires équipe  : 700,000 (TROP!)
──────────────────────────────
Rentabilité      : -100,000 ❌ PROBLÈME
```

### **Scenario 3 : Agent sous objectif**
```
Agent B vendu    : 180 kg en 5 jours
Objectif         : 50 kg/jour × 5 = 250 kg
Réalité          : 180 / 5 = 36 kg/jour
Status           : ❌ SOUS OBJECTIF (72% de l'objectif)
```

---

## ✨ À Retenir

- **Objectif agents = 50 kg/jour** (métrique clé supervision)
- **ROT = rôle** (pas entité) porté par superviseur (dual login)
- **Rentabilité nette** = CA − Coûts achat − Salaires − Dépenses
- **Marge %** doit rester 45–55% (sweet spot)
- **Dépenses** doivent rester < 15% du CA
- **Stock** ne doit pas dépasser 3M FCFA (capital gelé)

