#  Mart: Store Comparison

Ce modèle compare les performances des différents magasins du réseau **Local Bike**.

##  Objectif
Fournir une vision consolidée du chiffre d’affaires, du volume de commandes
et du panier moyen par magasin.

##  Sources
- `int_local_bike_database__sales`

##  Indicateurs clés
| Indicateur | Description |
|-------------|-------------|
| `total_revenue` | Chiffre d’affaires total (€) |
| `total_orders` | Nombre total de commandes |
| `total_customers` | Nombre de clients uniques |
| `avg_sales_per_customer` | Panier moyen par client (€) |

##  Dimensions
- `store_name`
- `store_city`

##  Usage
Utilisé par la direction commerciale pour identifier les meilleurs magasins et détecter les zones à potentiel.
