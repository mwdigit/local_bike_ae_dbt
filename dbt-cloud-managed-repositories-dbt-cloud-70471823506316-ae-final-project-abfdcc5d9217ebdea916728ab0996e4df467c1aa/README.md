Welcome to your new dbt project!

# 🚴‍♂️ Local Bike Analytics — Projet DBT

## 🎯 Axes d’Analyse

Le projet **Local Bike Analytics** vise à fournir une vision complète des opérations et de la performance du réseau Local Bike à travers plusieurs axes d’analyse :

| Axe d’analyse | Objectif principal |
|----------------|-------------------|
| **Performance commerciale** | Suivre les ventes, le chiffre d’affaires et les marges par période, catégorie et ville |
| **Comportement client** | Analyser la fidélisation, la fréquence d’achat et le revenu moyen par client |
| **Performance magasin** | Comparer les performances commerciales et opérationnelles entre les points de vente |
| **Efficacité des stocks** | Évaluer la rotation, la disponibilité et les niveaux de stock |
| **Performance du personnel** | Mesurer les ventes par employé et leur impact sur le chiffre d’affaires |
| *(à développer plus tard)* **Rentabilité et coûts opérationnels** | Identifier les leviers de rentabilité par zone |
| *(à développer plus tard)* **Satisfaction client** | Croiser les indicateurs de performance et les retours clients |

---

## 📁 Structure du projet

```
models/
├── sources/        # Données brutes (sources externes)
├── staging/        # Standardisation et nettoyage des données
├── intermediate/   # Tables métiers intermédiaires
├── marts/          # Tables finales destinées à l'analyse
└── schema.yml      # Tests et documentation
```

---

## 🧱 Architecture DBT

Le modèle suit une approche **layered** :

| Layer | Description |
|-------|--------------|
| **Sources** | Import des tables brutes (brands, products, stores...) |
| **Staging** | Nettoyage, typage et enrichissement des données sources |
| **Intermediate** | Consolidation des tables métiers (ventes, stocks, clients...) |
| **Marts** | Tables d’analyse prêtes à la consommation (Looker Studio) |

---

## 🧩 Modèles Marts Principaux

| Modèle | Objectif |
|---------|-----------|
| `mart_local_bike_database__sales_performance` | Analyse des ventes par période, ville et catégorie |
| `mart_local_bike_database__customer_behavior` | Analyse du comportement et de la fidélisation client |
| `mart_local_bike_database__stock_efficiency` | Évaluation de la rotation des stocks |
| `mart_local_bike_database__store_comparison` | Comparaison des performances magasins |
| `mart_local_bike_database__operations_dashboard` | Vue globale des opérations (ventes, stocks, employés) |

---

## 🧠 Principaux indicateurs

- **Chiffre d’affaires total (€)**  
- **Nombre de commandes et d’articles vendus**
- **Panier moyen client (€)**  
- **Ratio de rotation des stocks**  
- **Ventes moyennes par employé / par magasin**

---

## 🧪 Tests de données

Les tests DBT assurent la **qualité et la cohérence** des données :

- `not_null` : aucune valeur manquante sur les clés primaires  
- `unique` : unicité des identifiants  
- `relationships` : intégrité entre les modèles (ex : orders ↔ customers)  
- `accepted_values` : contrôle des champs catégoriels

---

## ⚙️ Déploiement

Deux environnements sont configurés :
- **Development** → dataset `dbt_final_project_dev`
- **Production** → dataset `dbt_final_project_prod`

La promotion Dev → Prod se fait via un **Job DBT Cloud** automatisé (merge sur `main`).

---

## 📊 Visualisation

Les modèles de la couche `marts` alimentent un **dashboard Looker Studio** regroupant :

- Performance commerciale globale  
- Fidélisation client  
- Rotation des stocks  
- Comparaison magasins  
- Synthèse des opérations

---

## 👤 Auteur

Projet réalisé par **Mick Mihajlovic** — Analytics Engineer  
Basé sur la base de données *Local Bike* (projet pédagogique).

---


### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [dbt community](https://getdbt.com/community) to learn from other analytics engineers
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices