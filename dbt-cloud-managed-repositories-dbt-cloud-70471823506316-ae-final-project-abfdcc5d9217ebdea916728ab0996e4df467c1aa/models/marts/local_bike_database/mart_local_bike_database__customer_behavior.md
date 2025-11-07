#  Mart: Customer Behavior

Ce modèle analyse le comportement et la fidélisation des clients du réseau **Local Bike**.

##  Objectif
Comprendre la répartition des clients par région et ville, 
évaluer la fréquence d’achat et le revenu moyen par client.

##  Sources
- `int_local_bike_database__customer_orders`

##  Indicateurs clés
| Indicateur | Description |
|-------------|-------------|
| `nb_customers` | Nombre total de clients |
| `nb_orders` | Nombre total de commandes |
| `total_revenue` | Revenu cumulé (€) |
| `avg_revenue_per_customer` | Revenu moyen par client |
| `avg_orders_per_customer` | Commandes moyennes par client |

##  Dimensions
- `customer_state`
- `customer_city`

## Usage
Ce modèle alimente les dashboards *Customer Overview* et *Customer Loyalty*.
