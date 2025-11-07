#  Mart: Sales Performance

Ce modèle fournit une vue agrégée des ventes du réseau **Local Bike**,
permettant d’analyser la performance commerciale à différents niveaux de granularité.

##  Objectif
Mesurer les ventes quotidiennes, hebdomadaires et mensuelles par ville et catégorie
afin de suivre l’évolution du chiffre d’affaires et du volume des commandes.

##  Sources
- `int_local_bike_database__sales`

##  Indicateurs clés
| Indicateur | Description |
|-------------|-------------|
| `total_sales` | Montant total des ventes (€) |
| `total_units_sold` | Nombre total d’articles vendus |
| `avg_unit_price` | Prix moyen par article |
| `total_orders` | Nombre total de commandes |

##  Granularité
1 ligne = combinaison (`date`, `store_city`, `category_name`)

##  Usage
Ce modèle alimente les tableaux de bord *Sales Overview* et *Top Stores* dans Looker Studio.
