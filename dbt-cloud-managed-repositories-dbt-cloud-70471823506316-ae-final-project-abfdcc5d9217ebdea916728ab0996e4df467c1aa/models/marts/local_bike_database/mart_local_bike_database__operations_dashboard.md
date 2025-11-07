#  Mart: Operations Dashboard

Ce modèle fournit une vue intégrée des performances opérationnelles du réseau **Local Bike**.

##  Objectif
Offrir une vision 360° des ventes, de la performance des employés
et de la gestion des stocks à l’échelle du magasin.

##  Sources
- `int_local_bike_database__sales`
- `int_local_bike_database__inventory`
- `int_local_bike_database__staff_performance`
- `int_local_bike_database__store_overview`

##  Indicateurs clés
| Indicateur | Description |
|-------------|-------------|
| `total_orders` | Nombre total de commandes |
| `total_sales` | Chiffre d’affaires total (€) |
| `total_customers` | Nombre de clients uniques |
| `avg_sales_per_staff` | Ventes moyennes par employé |
| `avg_stock_level` | Niveau moyen de stock |

##  Dimensions
- `store_name`
- `store_city`

##  Usage
Tableau de bord principal de la direction des opérations (vue quotidienne et mensuelle).
